import 'package:mindmesh_server/src/game/mission_seeder.dart';
import 'package:mindmesh_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given MindMesh Feature 1 game endpoint', (
    sessionBuilder,
    endpoints,
  ) {
    final session = sessionBuilder.build();

    setUp(() async {
      await MissionSeeder.seed(session);
    });

    test('when seeding runs twice then exactly two missions exist', () async {
      await MissionSeeder.seed(session);
      final missions = await endpoints.game.listMissions(sessionBuilder);

      expect(missions, hasLength(3));
      expect(
        missions.map((m) => m.title),
        containsAll(['The 9 PM Blackout', 'The Missing Trophy']),
      );
    });

    test(
      'when creating and joining a room then waiting room lists members',
      () async {
        final missions = await endpoints.game.listMissions(sessionBuilder);
        final created = await endpoints.game.createRoom(
          sessionBuilder,
          'Host',
          missions.first.id,
        );

        expect(created.isHost, isTrue);
        expect(created.room.code, matches(RegExp(r'^[A-Z]{4}$')));
        expect(created.room.players, hasLength(1));

        final joined = await endpoints.game.joinRoom(
          sessionBuilder,
          created.room.code.toLowerCase(),
          'Guest',
        );
        expect(joined.isHost, isFalse);

        final state = await endpoints.game.getRoomState(
          sessionBuilder,
          created.room.code,
          joined.playerToken,
        );
        expect(state.players.map((p) => p.nickname), ['Host', 'Guest']);
      },
    );

    test('when room has 5 players then a 6th player is rejected', () async {
      final missions = await endpoints.game.listMissions(sessionBuilder);
      final created = await endpoints.game.createRoom(
        sessionBuilder,
        'P1',
        missions.first.id,
      );

      for (var i = 2; i <= 5; i++) {
        await endpoints.game.joinRoom(sessionBuilder, created.room.code, 'P$i');
      }

      await expectLater(
        endpoints.game.joinRoom(sessionBuilder, created.room.code, 'P6'),
        throwsA(
          isA<GameException>().having((e) => e.code, 'code', 'room_full'),
        ),
      );
    });

    test(
      'when room is playing or finished then new players cannot join',
      () async {
        final missions = await endpoints.game.listMissions(sessionBuilder);
        final created = await endpoints.game.createRoom(
          sessionBuilder,
          'Host',
          missions.first.id,
        );
        var room = await GameRoom.db.findById(session, created.room.roomId);

        await GameRoom.db.updateRow(
          session,
          room!.copyWith(status: RoomStatus.playing),
        );
        await expectLater(
          endpoints.game.joinRoom(sessionBuilder, created.room.code, 'Late'),
          throwsA(
            isA<GameException>().having(
              (e) => e.code,
              'code',
              'game_already_started',
            ),
          ),
        );

        room = await GameRoom.db.findById(session, created.room.roomId);
        await GameRoom.db.updateRow(
          session,
          room!.copyWith(status: RoomStatus.finished),
        );
        await expectLater(
          endpoints.game.joinRoom(sessionBuilder, created.room.code, 'Late2'),
          throwsA(
            isA<GameException>().having((e) => e.code, 'code', 'room_finished'),
          ),
        );
      },
    );

    test('when non-member reads room state then access is rejected', () async {
      final missions = await endpoints.game.listMissions(sessionBuilder);
      final created = await endpoints.game.createRoom(
        sessionBuilder,
        'Host',
        missions.first.id,
      );

      await expectLater(
        endpoints.game.getRoomState(
          sessionBuilder,
          created.room.code,
          'not-a-member-token',
        ),
        throwsA(
          isA<GameException>().having((e) => e.code, 'code', 'unauthorized'),
        ),
      );
    });
  });
}
