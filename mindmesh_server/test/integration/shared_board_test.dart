import 'dart:async';

import 'package:mindmesh_server/src/game/mission_seeder.dart';
import 'package:mindmesh_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given MindMesh Feature 3 live shared board', (
    sessionBuilder,
    endpoints,
  ) {
    final session = sessionBuilder.build();

    setUp(() async {
      await MissionSeeder.seed(session);
    });

    test(
      'when sharing clues then ownership is enforced and stream updates live',
      () async {
        final missions = await endpoints.game.listMissions(sessionBuilder);
        final host = await endpoints.game.createRoom(
          sessionBuilder,
          'Host',
          missions.first.id,
        );
        final guest = await endpoints.game.joinRoom(
          sessionBuilder,
          host.room.code,
          'Guest',
        );
        await endpoints.game.startMission(
          sessionBuilder,
          host.room.code,
          host.playerToken,
        );

        final hostClues = await endpoints.game.getMyClues(
          sessionBuilder,
          host.room.code,
          host.playerToken,
        );

        await expectLater(
          endpoints.game.shareClue(
            sessionBuilder,
            host.room.code,
            guest.playerToken,
            hostClues.first.assignedClueId,
          ),
          throwsA(
            isA<GameException>().having(
              (e) => e.code,
              'code',
              'not_clue_owner',
            ),
          ),
        );

        final stream = endpoints.game.watchRoom(
          sessionBuilder,
          host.room.code,
          guest.playerToken,
        );

        final firstSnapshot = Completer<RoomSnapshot>();
        final secondSnapshot = Completer<RoomSnapshot>();
        final subscription = stream.listen(
          (snapshot) {
            if (!firstSnapshot.isCompleted) {
              firstSnapshot.complete(snapshot);
            } else if (!secondSnapshot.isCompleted) {
              secondSnapshot.complete(snapshot);
            }
          },
          onError: (Object error, StackTrace stackTrace) {
            if (!firstSnapshot.isCompleted) {
              firstSnapshot.completeError(error, stackTrace);
            } else if (!secondSnapshot.isCompleted) {
              secondSnapshot.completeError(error, stackTrace);
            }
          },
        );

        try {
          // Wait until watchRoom finishes its DB reads and subscribes.
          final initial = await firstSnapshot.future;
          expect(initial.sharedClues, isEmpty);

          await endpoints.game.shareClue(
            sessionBuilder,
            host.room.code,
            host.playerToken,
            hostClues.first.assignedClueId,
          );

          final updated = await secondSnapshot.future;
          expect(updated.sharedClues, hasLength(1));
          expect(
            updated.sharedClues.first.slotNumber,
            hostClues.first.slotNumber,
          );
        } finally {
          await subscription.cancel();
        }
      },
    );

    test('when finished room receives share then server rejects it', () async {
      final missions = await endpoints.game.listMissions(sessionBuilder);
      final host = await endpoints.game.createRoom(
        sessionBuilder,
        'Host',
        missions.first.id,
      );
      await endpoints.game.joinRoom(
        sessionBuilder,
        host.room.code,
        'Guest',
      );
      await endpoints.game.startMission(
        sessionBuilder,
        host.room.code,
        host.playerToken,
      );
      final hostClues = await endpoints.game.getMyClues(
        sessionBuilder,
        host.room.code,
        host.playerToken,
      );

      final room = await GameRoom.db.findById(session, host.room.roomId);
      await GameRoom.db.updateRow(
        session,
        room!.copyWith(status: RoomStatus.finished),
      );

      await expectLater(
        endpoints.game.shareClue(
          sessionBuilder,
          host.room.code,
          host.playerToken,
          hostClues.first.assignedClueId,
        ),
        throwsA(
          isA<GameException>().having((e) => e.code, 'code', 'room_finished'),
        ),
      );
    });
  });
}
