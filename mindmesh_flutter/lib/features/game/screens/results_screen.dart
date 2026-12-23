// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../theme/mindmesh_theme.dart';
import '../providers/game_providers.dart';

/// Shared results screen displayed simultaneously to every room member.
class ResultsScreen extends ConsumerWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(roomSessionProvider);
    if (session == null) return const SizedBox.shrink();

    final room = session.room;
    final options = room.mission.options;
    final isCorrect = room.isCorrect ?? false;
    final selectedIndex = room.selectedOptionIndex;
    final correctIndex = room.correctOptionIndex;
    final theme = Theme.of(context);

    final chosenText =
        selectedIndex != null &&
            selectedIndex >= 0 &&
            selectedIndex < options.length
        ? options[selectedIndex]
        : 'Unknown';
    final correctText =
        correctIndex != null &&
            correctIndex >= 0 &&
            correctIndex < options.length
        ? options[correctIndex]
        : 'Unavailable';

    final accent = isCorrect ? MindMeshTheme.success : MindMeshTheme.danger;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mission Results'),
        automaticallyImplyLeading: false,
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
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: LinearGradient(
                      colors: [
                        accent.withValues(alpha: 0.25),
                        MindMeshTheme.surface,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    border: Border.all(
                      color: accent.withValues(alpha: 0.65),
                      width: 1.6,
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isCorrect
                              ? Icons.emoji_events_rounded
                              : Icons.replay_circle_filled_rounded,
                          size: 40,
                          color: accent,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isCorrect ? 'Mystery Solved!' : 'Try Again Next Time',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isCorrect
                            ? 'Your team pieced the clues together and cracked ${room.mission.title}.'
                            : 'Your team submitted an answer for ${room.mission.title}, but it wasn’t quite right.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: MindMeshTheme.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MISSION QUESTION',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: MindMeshTheme.accentBlue,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          room.mission.question,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _AnswerResultCard(
                  label: 'TEAM’S CHOSEN ANSWER',
                  answerText: chosenText,
                  accent: accent,
                  icon: isCorrect
                      ? Icons.check_circle_rounded
                      : Icons.cancel_rounded,
                ),
                if (!isCorrect) ...[
                  const SizedBox(height: 12),
                  _AnswerResultCard(
                    label: 'CORRECT ANSWER',
                    answerText: correctText,
                    accent: MindMeshTheme.success,
                    icon: Icons.verified_rounded,
                  ),
                ],
                if (room.sharedClues.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  Text(
                    'All Clue Pieces',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < room.sharedClues.length; i++) ...[
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 26,
                                  height: 26,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: MindMeshTheme.accentBlue.withValues(
                                      alpha: 0.2,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${room.sharedClues[i].slotNumber}',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: MindMeshTheme.accentBlue,
                                          fontWeight: FontWeight.w800,
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    room.sharedClues[i].text,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (i < room.sharedClues.length - 1)
                            const Divider(
                              height: 1,
                              color: MindMeshTheme.border,
                            ),
                        ],
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () =>
                      ref.read(roomSessionProvider.notifier).leaveRoom(),
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('Back to Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnswerResultCard extends StatelessWidget {
  const _AnswerResultCard({
    required this.label,
    required this.answerText,
    required this.accent,
    required this.icon,
  });

  final String label;
  final String answerText;
  final Color accent;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: 0.55)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accent, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  answerText,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
