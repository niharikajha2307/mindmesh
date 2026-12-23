// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../theme/mindmesh_theme.dart';
import '../providers/game_providers.dart';

/// Shows the mission question and only the current player's secret clue cards.
class MissionScreen extends ConsumerStatefulWidget {
  const MissionScreen({super.key});

  @override
  ConsumerState<MissionScreen> createState() => _MissionScreenState();
}

class _MissionScreenState extends ConsumerState<MissionScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final session = ref.read(roomSessionProvider);
      if (session != null &&
          session.myClues.isEmpty &&
          !session.isLoadingClues) {
        ref.read(roomSessionProvider.notifier).loadMyClues();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(roomSessionProvider);
    if (session == null) return const SizedBox.shrink();

    final room = session.room;
    final theme = Theme.of(context);
    final currentPlayer = room.players
        .where((p) => p.id == session.playerId)
        .firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(room.mission.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: MindMeshTheme.surfaceElevated,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: MindMeshTheme.border),
                ),
                child: Text(
                  room.code,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                    color: MindMeshTheme.accentBlue,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: [
                if (currentPlayer != null) ...[
                  Row(
                    children: [
                      const Icon(
                        Icons.person_outline_rounded,
                        size: 18,
                        color: MindMeshTheme.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        currentPlayer.nickname,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (session.isHost) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: MindMeshTheme.accentViolet.withValues(
                              alpha: 0.22,
                            ),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'HOST',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: MindMeshTheme.accentViolet,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MISSION QUESTION',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: MindMeshTheme.accentBlue,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.3,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          room.mission.question,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 20,
                      color: MindMeshTheme.accentViolet,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Your Secret Clues',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Reload my clues',
                      onPressed: session.isLoadingClues
                          ? null
                          : () => ref
                                .read(roomSessionProvider.notifier)
                                .loadMyClues(),
                      icon: const Icon(Icons.refresh_rounded, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Only you can see these cards. Keep them secret until you share them on the board in Feature 3.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: MindMeshTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                if (session.isLoadingClues)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 36),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  )
                else if (session.cluesError != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            session.cluesError!,
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            onPressed: () => ref
                                .read(roomSessionProvider.notifier)
                                .loadMyClues(),
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (session.myClues.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.visibility_rounded,
                            size: 36,
                            color: MindMeshTheme.accentBlue,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No secret clues for you this round',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'With 5 players and 4 clue pieces, 4 teammates receive clues and you act as the team strategist. Watch the shared board together once Feature 3 is added!',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: MindMeshTheme.textSecondary,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final clue in session.myClues) ...[
                    _SecretClueCard(clue: clue),
                    const SizedBox(height: 12),
                  ],
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: () =>
                      ref.read(roomSessionProvider.notifier).leaveRoom(),
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Leave Room'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SecretClueCard extends StatelessWidget {
  const _SecretClueCard({required this.clue});

  final ClueView clue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            MindMeshTheme.accentViolet.withValues(alpha: 0.2),
            MindMeshTheme.surface,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: MindMeshTheme.accentViolet.withValues(alpha: 0.55),
          width: 1.4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: MindMeshTheme.accentViolet.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'CLUE PIECE ${clue.slotNumber} OF 4',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.shield_outlined,
                size: 18,
                color: MindMeshTheme.accentViolet,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            clue.text,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
