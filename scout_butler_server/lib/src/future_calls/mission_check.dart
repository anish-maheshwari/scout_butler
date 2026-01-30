import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../logic/scraper.dart';

class MissionCheckFutureCall extends FutureCall {
  @override
  Future<void> invoke(Session session, SerializableModel? object) async {
    // This call is intended to be triggered periodically or for specific missions
    if (object == null) {
      // Periodic check for all active missions
      final activeMissions = await Mission.db.find(
        session,
        where: (t) => t.isActive.equals(true),
        include: Mission.include(
          conditions: Condition.includeList(),
        ),
      );

      for (var mission in activeMissions) {
        await _checkSingleMission(session, mission.id!);
      }

      // Schedule next periodic check in 10 minutes
      await session.serverpod.futureCallWithDelay(
        'missionCheck',
        null,
        const Duration(minutes: 10),
      );
    }
  }

  Future<void> _checkSingleMission(Session session, int missionId) async {
    final mission = await Mission.db.findById(
      session,
      missionId,
      include: Mission.include(
        conditions: Condition.includeList(),
      ),
    );

    if (mission == null) return;

    final result = await Scraper.checkMission(mission);

    // Update mission with latest metadata
    await Mission.db.updateRow(session, mission);

    // Save result
    await CheckResult.db.insertRow(session, result);

    // Notify user via Stream if conditions met or metadata changed significantly
    // (Actual streaming implementation will be in Endpoint, but we can trigger it here)
    session.messages.postMessage(
      'user_${mission.userInfoId}',
      mission, // Send the updated mission to the user's stream
    );

    if (result.success && mission.conditions != null && mission.conditions!.isNotEmpty) {
       // Alert logic here (e.g., push notification placeholder)
       print('CONDITION MET for Mission ${mission.name}: ${result.message}');
    }
  }
}
