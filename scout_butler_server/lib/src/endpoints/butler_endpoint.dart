import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';
import '../generated/protocol.dart';
import '../logic/scraper.dart';

class ButlerEndpoint extends Endpoint {
  
  /// Returns a stable integer user id for the current session.
  /// Works with both legacy UserInfo (int id) and IDP auth (UUID → synthetic id).
  Future<int?> _getAuthId(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) return null;

    final identifier = authInfo.userIdentifier;

    // Legacy: identifier is already an int (e.g. from serverpod_auth UserInfo id)
    final id = int.tryParse(identifier);
    if (id != null) return id;

    // Look up UserInfo by identifier (some setups create UserInfo for IDP users)
    try {
      final userInfo = await Users.findUserByIdentifier(session, identifier);
      if (userInfo != null) return userInfo.id;
    } catch (_) {
      // findUserByIdentifier may throw if identifier format doesn't match
    }

    // IDP-only: no UserInfo row (e.g. email sign-in with auth_core only).
    // Use a stable synthetic id from the UUID so missions still belong to this user.
    return _syntheticUserId(identifier);
  }

  /// Stable positive int from a string identifier (e.g. UUID). Same string → same int.
  static int _syntheticUserId(String identifier) {
    int hash = identifier.hashCode;
    if (hash < 0) hash = -hash;
    if (hash == 0) hash = 1;
    return hash % 0x7FFFFFFF;
  }

  // Create or Update Mission
  Future<Mission> saveMission(Session session, Mission mission) async {
    final authId = await _getAuthId(session);
    if (authId == null) throw Exception('Authentication required');

    mission.userInfoId = authId;

    if (mission.id != null) {
       await Mission.db.updateRow(session, mission);
    } else {
       mission = await Mission.db.insertRow(session, mission);
    }

    // Save conditions if any (mission.id is now set)
    if (mission.conditions != null && mission.conditions!.isNotEmpty) {
      for (var condition in mission.conditions!) {
        condition.missionId = mission.id!;
        if (condition.id != null) {
          await Condition.db.updateRow(session, condition);
        } else {
          await Condition.db.insertRow(session, condition);
        }
      }
    }

    // Perform scrape to get metadata (don't fail the whole save if scrape fails)
    CheckResult result;
    try {
      result = await Scraper.checkMission(mission);
    } catch (e, st) {
      session.log('Scraper failed for mission ${mission.id}: $e');
      session.log('Stack: $st');
      result = CheckResult(
        missionId: mission.id!,
        timestamp: DateTime.now(),
        success: false,
        message: 'Could not fetch page: $e',
      );
    }

    if (mission.id != null && mission.id! > 0) {
      await CheckResult.db.insertRow(session, result);
    }

    // Update mission metadata in DB (imageUri, lastPrice, lastSize from scraper)
    await Mission.db.updateRow(session, mission);

    return mission;
  }

  // Get All Missions for current user
  Future<List<Mission>> getMissions(Session session) async {
    final authId = await _getAuthId(session);
    if (authId == null) throw Exception('Authentication required');

    return await Mission.db.find(
      session,
      where: (t) => t.userInfoId.equals(authId),
      orderBy: (t) => t.name,
      include: Mission.include(
        conditions: Condition.includeList(),
      )
    );
  }

  // Delete Mission
  Future<void> deleteMission(Session session, int id) async {
    final authId = await _getAuthId(session);
    if (authId == null) throw Exception('Authentication required');

    var mission = await Mission.db.findById(session, id);
    if (mission != null && mission.userInfoId == authId) {
      await Mission.db.deleteRow(session, mission);
    }
  }

  // Manually Run Check
  Future<CheckResult> runCheck(Session session, int missionId) async {
    final authId = await _getAuthId(session);
    if (authId == null) throw Exception('Authentication required');

    var mission = await Mission.db.findById(
      session, 
      missionId,
      include: Mission.include(
        conditions: Condition.includeList(),
      )
    );

    if (mission == null || mission.userInfoId != authId) {
      throw Exception('Mission not found or access denied');
    }

    var result = await Scraper.checkMission(mission);
    
    // Update mission with latest metadata
    await Mission.db.updateRow(session, mission);

    // Save Result
    await CheckResult.db.insertRow(session, result);
    
    // Notify Dashboard via Stream
    session.messages.postMessage(
      'user_$authId',
      mission,
    );

    return result;
  }

  @override
  Future<void> streamOpened(StreamingSession session) async {
    final authId = await _getAuthId(session);
    if (authId != null) {
      session.messages.addListener('user_$authId', (message) {
        sendStreamMessage(session, message);
      });
    }
  }
}
