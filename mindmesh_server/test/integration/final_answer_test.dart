import 'dart:async';

import 'package:mindmesh_server/src/game/mission_seeder.dart';
import 'package:mindmesh_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given MindMesh Feature 4 final answer', (
    sessionBuilder,
    endpoints,
  ) {
    final session = sessionBuilder.build();

    setUp(() async {
      await MissionSeeder.seed(session);
    });

    Future<({String code, String hostToken, String guestToken})>
    startTwoPlayerGame({bool shareAll = true}) async {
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

      if (shareAll) {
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
        for (final clue in hostClues) {
          await endpoints.game.shareClue(
            sessionBuilder,
            host.room.code,
            host.playerToken,
            clue.assignedClueId,
          );
        }
        for (final clue in guestClues) {
          await endpoints.game.shareClue(
            sessionBuilder,
            host.room.code,
            guest.playerToken,
            clue.assignedClueId,
          );
        }
      }

      return (
        code: host.room.code,
        hostToken: host.playerToken,
        guestToken: guest.playerToken,
      );
    }

    test(
      'when clues are incomplete or option invalid then submit is rejected',
      () async {
        final game = await startTwoPlayerGame(shareAll: false);

        final playingState = await endpoints.game.getRoomState(
          sessionBuilder,
          game.code,
          game.hostToken,
        );
        expect(playingState.correctOptionIndex, isNull);

        await expectLater(
          endpoints.game.submitAnswer(
            sessionBuilder,
            game.code,
            game.hostToken,
            3,
          ),
          throwsA(
            isA<GameException>().having(
              (e) => e.code,
              'code',
              'clues_not_complete',
            ),
          ),
        );

        final completeGame = await startTwoPlayerGame(shareAll: true);
        await expectLater(
          endpoints.game.submitAnswer(
            sessionBuilder,
            completeGame.code,
            completeGame.guestToken,
            99,
          ),
          throwsA(
            isA<GameException>().having(
              (e) => e.code,
              'code',
              'invalid_option',
            ),
          ),
        );
      },
    );

    test(
      'when a member submits final answer then result broadcasts and second submit fails',
      () async {
        final game = await startTwoPlayerGame(shareAll: true);

        final stream = endpoints.game.watchRoom(
          sessionBuilder,
          game.code,
          game.hostToken,
        );
        final first = Completer<RoomSnapshot>();
        final second = Completer<RoomSnapshot>();
        final sub = stream.listen(
          (snap) {
            if (!first.isCompleted) {
              first.complete(snap);
            } else if (!second.isCompleted) {
              second.complete(snap);
            }
          },
          onError: (Object error, StackTrace stackTrace) {
            if (!first.isCompleted) {
              first.completeError(error, stackTrace);
            } else if (!second.isCompleted) {
              second.completeError(error, stackTrace);
            }
          },
        );

        try {
          final initial = await first.future;
          expect(initial.correctOptionIndex, isNull);
          expect(initial.status, RoomStatus.playing);

          final finished = await endpoints.game.submitAnswer(
            sessionBuilder,
            game.code,
            game.guestToken,
            3,
          );
          expect(finished.status, RoomStatus.finished);
          expect(finished.isCorrect, isTrue);
          expect(finished.selectedOptionIndex, 3);
          expect(finished.correctOptionIndex, 3);
          expect(finished.finishedAt, isNotNull);

          final broadcasted = await second.future;
          expect(broadcasted.status, RoomStatus.finished);
          expect(broadcasted.isCorrect, isTrue);
          expect(broadcasted.correctOptionIndex, 3);
        } finally {
          await sub.cancel();
        }

        await expectLater(
          endpoints.game.submitAnswer(
            sessionBuilder,
            game.code,
            game.hostToken,
            0,
          ),
          throwsA(
            isA<GameException>().having((e) => e.code, 'code', 'room_finished'),
          ),
        );
      },
    );
  });
}
