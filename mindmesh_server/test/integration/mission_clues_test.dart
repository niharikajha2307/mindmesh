import 'package:mindmesh_server/src/game/mission_seeder.dart';
import 'package:mindmesh_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given MindMesh Feature 2 clue assignment', (
    sessionBuilder,
    endpoints,
  ) {
    final session = sessionBuilder.build();

    setUp(() async {
      await MissionSeeder.seed(session);
    });

    test(
      'when fewer than 2 or more than 5 players then start is rejected',
      () async {
        final missions = await endpoints.game.listMissions(sessionBuilder);
        final created = await endpoints.game.createRoom(
          sessionBuilder,
          'Host',
          missions.first.id,
        );

        await expectLater(
          endpoints.game.startMission(
            sessionBuilder,
            created.room.code,
            created.playerToken,
          ),
          throwsA(
            isA<GameException>().having(
              (e) => e.code,
              'code',
              'invalid_player_count',
            ),
          ),
        );

        for (var i = 2; i <= 5; i++) {
          await endpoints.game.joinRoom(
            sessionBuilder,
            created.room.code,
            'P$i',
          );
        }
        await RoomPlayer.db.insertRow(
          session,
          RoomPlayer(
            roomId: created.room.roomId,
            nickname: 'P6',
            token: 'extra-player-token',
            isHost: false,
          ),
        );

        await expectLater(
          endpoints.game.startMission(
            sessionBuilder,
            created.room.code,
            created.playerToken,
          ),
          throwsA(
            isA<GameException>().having(
              (e) => e.code,
              'code',
              'invalid_player_count',
            ),
          ),
        );
      },
    );

    test('when non-host starts mission then server rejects it', () async {
      final missions = await endpoints.game.listMissions(sessionBuilder);
      final created = await endpoints.game.createRoom(
        sessionBuilder,
        'Host',
        missions.first.id,
      );
      final guest = await endpoints.game.joinRoom(
        sessionBuilder,
        created.room.code,
        'Guest',
      );

      await expectLater(
        endpoints.game.startMission(
          sessionBuilder,
          created.room.code,
          guest.playerToken,
        ),
        throwsA(
          isA<GameException>().having((e) => e.code, 'code', 'host_only'),
        ),
      );
    });

    test('when 2 players start then each gets 2 unique clues', () async {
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

      final started = await endpoints.game.startMission(
        sessionBuilder,
        host.room.code,
        host.playerToken,
      );
      expect(started.status, RoomStatus.playing);

      final hostClues = await endpoints.game.getMyClues(
        sessionBuilder,
        host.room.code,
        host.playerToken,
      );
      final guestClues = await endpoints.game.getMyClues(
        sessionBuilder,
        host.room.code,
        guest.playerToken,
      );

      expect(hostClues, hasLength(2));
      expect(guestClues, hasLength(2));
      final hostSlots = hostClues.map((c) => c.slotNumber).toSet();
      final guestSlots = guestClues.map((c) => c.slotNumber).toSet();
      expect(hostSlots.intersection(guestSlots), isEmpty);
      expect(hostSlots.union(guestSlots), {1, 2, 3, 4});
    });

    test(
      'when 5 players start then first 4 get 1 clue and 5th gets 0',
      () async {
        final missions = await endpoints.game.listMissions(sessionBuilder);
        final tokens = <String>[];
        final host = await endpoints.game.createRoom(
          sessionBuilder,
          'P1',
          missions.last.id,
        );
        tokens.add(host.playerToken);

        for (var i = 2; i <= 5; i++) {
          final p = await endpoints.game.joinRoom(
            sessionBuilder,
            host.room.code,
            'P$i',
          );
          tokens.add(p.playerToken);
        }

        await endpoints.game.startMission(
          sessionBuilder,
          host.room.code,
          host.playerToken,
        );

        final counts = <int>[];
        for (final token in tokens) {
          final clues = await endpoints.game.getMyClues(
            sessionBuilder,
            host.room.code,
            token,
          );
          counts.add(clues.length);
        }
        expect(counts, [1, 1, 1, 1, 0]);

        await expectLater(
          endpoints.game.getMyClues(
            sessionBuilder,
            host.room.code,
            'outsider-token',
          ),
          throwsA(
            isA<GameException>().having((e) => e.code, 'code', 'unauthorized'),
          ),
        );
      },
    );
  });
}
