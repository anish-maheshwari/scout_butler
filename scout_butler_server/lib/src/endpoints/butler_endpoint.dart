import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';
import '../generated/protocol.dart';
import '../logic/scraper.dart';

class ButlerEndpoint extends Endpoint {
  
  Future<int?> _getAuthId(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      print('[AUTH DEBUG] No authenticated info in session');
      return null;
    }
    
    print('[AUTH DEBUG] Authenticated Identifier: ${authInfo.userIdentifier}');

    // Try parsing as int first (legacy/standard)
    final id = int.tryParse(authInfo.userIdentifier);
    if (id != null) {
      print('[AUTH DEBUG] Identifier is an Int: $id');
      return id;
    }

    // Otherwise lookup by identifier (IDP/Modern)
    final userInfo = await Users.findUserByIdentifier(session, authInfo.userIdentifier);
    if (userInfo != null) {
      print('[AUTH DEBUG] Found UserInfo via identifier: ${userInfo.id}');
      return userInfo.id;
    }

    // FALLBACK: List all users to see what's in the DB
    print('[AUTH DEBUG] UserInfo NOT FOUND for identifier. Listing all users...');
    final allUsers = await UserInfo.db.find(session);
    for (var u in allUsers) {
      print('[AUTH DEBUG] DB User: id=${u.id}, identifier=${u.userIdentifier}, email=${u.email}');
    }

    return null;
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

    // Save conditions if any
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

    // Perform scrape to get metadata
    final result = await Scraper.checkMission(mission);
    
    // Save the scan result
    await CheckResult.db.insertRow(session, result);

    // Update mission metadata in DB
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
