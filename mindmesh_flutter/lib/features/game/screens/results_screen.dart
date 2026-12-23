// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../theme/mindmesh_theme.dart';
import '../providers/game_providers.dart';
import '../widgets/party_widgets.dart';

/// Shared playful results screen with confetti on win and gentle shake on miss.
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

    final heroCard = PartyCard(
      color: isCorrect ? MindMeshTheme.cardMint : MindMeshTheme.cardCoral,
      padding: const EdgeInsets.all(24),
      shadowOffset: 6,
      child: Column(
        children: [
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              color: isCorrect
                  ? MindMeshTheme.sunnyYellow
                  : MindMeshTheme.coralRed,
              shape: BoxShape.circle,
              border: Border.all(color: MindMeshTheme.ink, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: MindMeshTheme.ink,
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Icon(
              isCorrect
                  ? Icons.emoji_events_rounded
                  : Icons.sentiment_dissatisfied_rounded,
              size: 44,
              color: isCorrect ? MindMeshTheme.ink : Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isCorrect ? 'Woohoo! Mystery Solved!' : 'Oops! Try Again!',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isCorrect
                ? 'Dream team! You nailed ${room.mission.title} together!'
                : 'So close on ${room.mission.title} — give the next round a shot!',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: MindMeshTheme.inkSoft,
              height: 1.38,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Results'),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Center(
              child: PartyBadge(
                text: room.code,
                background: MindMeshTheme.sunnyYellow,
                textColor: MindMeshTheme.ink,
                letterSpacing: 1.8,
              ),
            ),
          ),
        ],
      ),
      body: PartyBackground(
        child: Stack(
          children: [
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                    children: [
                      if (isCorrect)
                        BouncyCounter(valueKey: 'win', child: heroCard)
                      else
                        GentleShake(child: heroCard),
                      const SizedBox(height: 16),
                      if (room.players.isNotEmpty) ...[
                        Center(
                          child: Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            alignment: WrapAlignment.center,
                            children: [
                              for (final p in room.players)
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    PartyAvatar(
                                      seed: p.id,
                                      nickname: p.nickname,
                                      size: 42,
                                      showCrown: p.isHost,
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      p.nickname,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      PartyCard(
                        color: MindMeshTheme.cardYellow,
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const PartyBadge(
                              text: 'THE QUESTION',
                              background: MindMeshTheme.skyBlue,
                              textColor: Colors.white,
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
                      const SizedBox(height: 12),
                      _AnswerResultCard(
                        label: 'TEAM’S GUESS',
                        answerText: chosenText,
                        bgColor: isCorrect
                            ? MindMeshTheme.cardMint
                            : MindMeshTheme.cardCoral,
                        badgeColor: isCorrect
                            ? MindMeshTheme.mintGreen
                            : MindMeshTheme.coralRed,
                        icon: isCorrect
                            ? Icons.check_circle_rounded
                            : Icons.cancel_rounded,
                      ),
                      if (!isCorrect) ...[
                        const SizedBox(height: 12),
                        _AnswerResultCard(
                          label: 'RIGHT ANSWER',
                          answerText: correctText,
                          bgColor: MindMeshTheme.cardMint,
                          badgeColor: MindMeshTheme.mintGreen,
                          icon: Icons.verified_rounded,
                        ),
                      ],
                      if (room.sharedClues.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        Text(
                          'All Clue Pieces',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            shadows: const [
                              Shadow(
                                color: MindMeshTheme.ink,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        PartyCard(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            children: [
                              for (
                                var i = 0;
                                i < room.sharedClues.length;
                                i++
                              ) ...[
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 28,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: MindMeshTheme.sunnyYellow,
                                          borderRadius: BorderRadius.circular(
                                            9,
                                          ),
                                          border: Border.all(
                                            color: MindMeshTheme.ink,
                                            width: 2,
                                          ),
                                        ),
                                        child: Text(
                                          '${room.sharedClues[i].slotNumber}',
                                          style: theme.textTheme.labelLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          room.sharedClues[i].text,
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                height: 1.38,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (i < room.sharedClues.length - 1)
                                  const Divider(
                                    height: 1,
                                    thickness: 1.6,
                                    color: Color(0xFFE2E8F0),
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      PartyButton(
                        label: 'Back to Home',
                        icon: Icons.home_rounded,
                        color: MindMeshTheme.sunnyYellow,
                        shadowColor: MindMeshTheme.sunnyYellowDark,
                        textColor: MindMeshTheme.ink,
                        onPressed: () =>
                            ref.read(roomSessionProvider.notifier).leaveRoom(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (isCorrect) const Positioned.fill(child: ConfettiOverlay()),
          ],
        ),
      ),
    );
  }
}

class _AnswerResultCard extends StatelessWidget {
  const _AnswerResultCard({
    required this.label,
    required this.answerText,
    required this.bgColor,
    required this.badgeColor,
    required this.icon,
  });

  final String label;
  final String answerText;
  final Color bgColor;
  final Color badgeColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PartyCard(
      color: bgColor,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: badgeColor, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PartyBadge(
                  text: label,
                  background: badgeColor,
                  textColor: Colors.white,
                ),
                const SizedBox(height: 6),
                Text(
                  answerText,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.32,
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
