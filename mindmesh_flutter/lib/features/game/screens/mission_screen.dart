// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../theme/mindmesh_theme.dart';
import '../providers/game_providers.dart';
import '../widgets/party_widgets.dart';

/// Playful mission board with live flipping clues, bouncy counter, and answer picker.
class MissionScreen extends ConsumerStatefulWidget {
  const MissionScreen({super.key});

  @override
  ConsumerState<MissionScreen> createState() => _MissionScreenState();
}

class _MissionScreenState extends ConsumerState<MissionScreen> {
  int? _selectedOptionIndex;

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

  Future<void> _confirmAndSubmit(List<String> options) async {
    final index = _selectedOptionIndex;
    if (index == null || index < 0 || index >= options.length) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: PartyCard(
            color: MindMeshTheme.cardYellow,
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Lock In This Answer?',
                  textAlign: TextAlign.center,
                  style: Theme.of(dialogContext).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: MindMeshTheme.ink, width: 2.2),
                  ),
                  child: Text(
                    '“${options[index]}”',
                    textAlign: TextAlign.center,
                    style: Theme.of(dialogContext).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Everyone sees the results right away!',
                  textAlign: TextAlign.center,
                  style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(
                    color: MindMeshTheme.inkSoft,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                PartyButton(
                  label: 'Yes, Lock It In!',
                  icon: Icons.check_rounded,
                  color: MindMeshTheme.mintGreen,
                  shadowColor: MindMeshTheme.mintGreenDark,
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                ),
                const SizedBox(height: 10),
                PartyOutlinedButton(
                  label: 'Wait, Go Back',
                  height: 46,
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (confirmed == true && mounted) {
      await ref.read(roomSessionProvider.notifier).submitAnswer(index);
    }
  }

  static const _roundNames = ['The Discovery', 'The Twist', 'The Final Verdict'];

  String _roundTitle(int round) =>
      'Round $round: ${_roundNames[(round - 1).clamp(0, 2)]}';

  void _announceRound(int round) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: MindMeshTheme.cardYellow,
        title: Text(_roundTitle(round), textAlign: TextAlign.center),
        content: const Text(
          'New evidence has arrived. Check your secret clues!',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text("Let's go!"),
          ),
        ],
      ),
    );
  }

  String _progressCopy(int sharedCount, int totalClues) {
    final remaining = (totalClues - sharedCount).clamp(0, totalClues);
    if (sharedCount == 0) {
      return 'Share clues to begin!';
    }
    if (remaining == 0) {
      return 'All $totalClues pieces found!';
    }
    return 'Piece found! $remaining to go';
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(roomSessionProvider.select((s) => s?.room.currentRound), (
      previous,
      next,
    ) {
      if (previous != null && next != null && next > previous) {
        _announceRound(next);
      }
    });
    final session = ref.watch(roomSessionProvider);
    if (session == null) return const SizedBox.shrink();

    final room = session.room;
    final theme = Theme.of(context);
    final currentPlayer = room.players
        .where((p) => p.id == session.playerId)
        .firstOrNull;
    final sharedBySlot = {for (final c in room.sharedClues) c.slotNumber: c};
    final sharedCount = room.sharedClues.length;
    final totalClues = room.totalClues;
    final allShared = sharedCount >= totalClues;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(room.mission.title),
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
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
                  if (currentPlayer != null) ...[
                    Row(
                      children: [
                        PartyAvatar(
                          seed: currentPlayer.id,
                          nickname: currentPlayer.nickname,
                          size: 40,
                          showCrown: session.isHost,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            currentPlayer.nickname,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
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
                        ),
                        const SizedBox(width: 8),
                        _LiveStatusPill(connected: session.isLiveConnected),
                      ],
                    ),
                    const SizedBox(height: 14),
                  ],
                  if (session.errorMessage != null) ...[
                    PartyCard(
                      color: MindMeshTheme.cardYellow,
                      padding: const EdgeInsets.all(12),
                      borderRadius: 16,
                      shadowOffset: 3,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.wifi_off_rounded,
                            size: 20,
                            color: MindMeshTheme.tangerine,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              session.errorMessage!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                  if (room.totalRounds > 1) ...[
                    Center(
                      child: PartyBadge(
                        text: _roundTitle(room.currentRound),
                        background: MindMeshTheme.sunnyYellow,
                        textColor: MindMeshTheme.ink,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  PartyCard(
                    color: MindMeshTheme.cardYellow,
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const PartyBadge(
                          text: 'THE MYSTERY',
                          background: MindMeshTheme.skyBlue,
                          textColor: Colors.white,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          room.mission.question,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            height: 1.32,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Text(
                        'Clue Board',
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
                      const Spacer(),
                      BouncyCounter(
                        valueKey: sharedCount,
                        child: PartyBadge(
                          text: '$sharedCount of $totalClues',
                          background: allShared
                              ? MindMeshTheme.mintGreen
                              : MindMeshTheme.sunnyYellow,
                          textColor: allShared
                              ? Colors.white
                              : MindMeshTheme.ink,
                          leading: Icon(
                            allShared
                                ? Icons.celebration_rounded
                                : Icons.extension_rounded,
                            size: 16,
                            color: allShared ? Colors.white : MindMeshTheme.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _progressCopy(sharedCount, totalClues),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 16,
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: MindMeshTheme.ink, width: 2.2),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(
                          end: totalClues == 0 ? 0 : sharedCount / totalClues,
                        ),
                        duration: const Duration(milliseconds: 420),
                        curve: Curves.easeOutBack,
                        builder: (context, value, _) => LinearProgressIndicator(
                          value: value.clamp(0.0, 1.0),
                          backgroundColor: MindMeshTheme.cardSoft,
                          color: allShared
                              ? MindMeshTheme.mintGreen
                              : MindMeshTheme.sunnyYellow,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (var slot = 1; slot <= totalClues; slot++) ...[
                    FlipPopCard(
                      stateKey: 'slot-$slot-${sharedBySlot[slot] != null}',
                      child: _BoardSlotCard(
                        slotNumber: slot,
                        clue: sharedBySlot[slot],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (allShared && room.currentRound < room.totalRounds) ...[
                    const SizedBox(height: 12),
                    PartyButton(
                      label: session.isHost
                          ? 'Start Next Round'
                          : 'Waiting for the host...',
                      icon: Icons.arrow_forward_rounded,
                      color: MindMeshTheme.mintGreen,
                      shadowColor: MindMeshTheme.mintGreenDark,
                      onPressed: session.isHost
                          ? () => ref
                                .read(roomSessionProvider.notifier)
                                .nextRound()
                          : null,
                    ),
                  ],
                  if (allShared && room.currentRound >= room.totalRounds) ...[
                    const SizedBox(height: 12),
                    _FinalAnswerPanel(
                      options: room.mission.options,
                      selectedIndex: _selectedOptionIndex,
                      isSubmitting: session.isSubmittingAnswer,
                      onSelect: (index) =>
                          setState(() => _selectedOptionIndex = index),
                      onSubmit: () => _confirmAndSubmit(room.mission.options),
                    ),
                  ],
                  const SizedBox(height: 22),
                  if (session.actionError != null) ...[
                    GentleShake(
                      key: ValueKey(session.actionError),
                      child: PartyErrorBanner(message: session.actionError!),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Row(
                    children: [
                      const Icon(
                        Icons.lock_rounded,
                        size: 22,
                        color: MindMeshTheme.sunnyYellow,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Your Secret Clues',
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
                      const Spacer(),
                      IconButton(
                        tooltip: 'Reload my clues',
                        onPressed: session.isLoadingClues
                            ? null
                            : () => ref
                                  .read(roomSessionProvider.notifier)
                                  .loadMyClues(),
                        icon: const Icon(
                          Icons.refresh_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Only you can see these — pop them onto the board when ready!',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (session.isLoadingClues)
                    const PartyCard(
                      padding: EdgeInsets.symmetric(vertical: 34),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: MindMeshTheme.berryPurple,
                        ),
                      ),
                    )
                  else if (session.cluesError != null)
                    PartyCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            session.cluesError!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          PartyOutlinedButton(
                            label: 'Retry',
                            icon: Icons.refresh_rounded,
                            onPressed: () => ref
                                .read(roomSessionProvider.notifier)
                                .loadMyClues(),
                          ),
                        ],
                      ),
                    )
                  else if (session.myClues.isEmpty)
                    PartyCard(
                      color: MindMeshTheme.cardLavender,
                      child: Column(
                        children: [
                          const Icon(
                            Icons.psychology_rounded,
                            size: 42,
                            color: MindMeshTheme.berryPurple,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'You’re the Master Detective!',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'No secret clues for you right now. Help connect the dots on the board above!',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: MindMeshTheme.inkSoft,
                              height: 1.4,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (final clue in session.myClues) ...[
                      _SecretClueCard(
                        clue: clue,
                        isSharing: session.sharingClueId == clue.assignedClueId,
                        shareDisabled:
                            session.sharingClueId != null ||
                            room.status != RoomStatus.playing,
                        onShare: () => ref
                            .read(roomSessionProvider.notifier)
                            .shareClue(clue.assignedClueId),
                      ),
                      const SizedBox(height: 12),
                    ],
                  const SizedBox(height: 14),
                  PartyOutlinedButton(
                    label: 'Leave Room',
                    icon: Icons.logout_rounded,
                    onPressed: () =>
                        ref.read(roomSessionProvider.notifier).leaveRoom(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LiveStatusPill extends StatelessWidget {
  const _LiveStatusPill({required this.connected});

  final bool connected;

  @override
  Widget build(BuildContext context) {
    final dotColor = connected
        ? MindMeshTheme.mintGreen
        : MindMeshTheme.sunnyYellow;
    return PartyBadge(
      text: connected ? 'LIVE' : 'SYNCING',
      background: Colors.white,
      textColor: MindMeshTheme.ink,
      leading: Container(
        width: 9,
        height: 9,
        decoration: BoxDecoration(
          color: dotColor,
          shape: BoxShape.circle,
          border: Border.all(color: MindMeshTheme.ink, width: 1.4),
        ),
      ),
    );
  }
}

class _BoardSlotCard extends StatelessWidget {
  const _BoardSlotCard({
    required this.slotNumber,
    required this.clue,
  });

  final int slotNumber;
  final ClueView? clue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final revealed = clue != null;

    return PartyCard(
      color: revealed ? Colors.white : MindMeshTheme.cardSoft,
      padding: const EdgeInsets.all(14),
      borderRadius: 20,
      shadowOffset: revealed ? 4 : 2,
      borderWidth: revealed ? 2.6 : 2.0,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: revealed
                  ? MindMeshTheme.mintGreen
                  : MindMeshTheme.sunnyYellow,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: MindMeshTheme.ink, width: 2.2),
            ),
            child: Text(
              '$slotNumber',
              style: theme.textTheme.titleMedium?.copyWith(
                color: revealed ? Colors.white : MindMeshTheme.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: revealed
                ? Text(
                    clue!.text,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.38,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      'Mystery piece #$slotNumber hiding...',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: MindMeshTheme.inkSoft,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _SecretClueCard extends StatelessWidget {
  const _SecretClueCard({
    required this.clue,
    required this.isSharing,
    required this.shareDisabled,
    required this.onShare,
  });

  final ClueView clue;
  final bool isSharing;
  final bool shareDisabled;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PartyCard(
      color: clue.isShared
          ? MindMeshTheme.cardMint
          : MindMeshTheme.cardLavender,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              PartyBadge(
                text: 'PIECE ${clue.slotNumber}',
                background: clue.isShared
                    ? MindMeshTheme.mintGreen
                    : MindMeshTheme.berryPurple,
                textColor: Colors.white,
              ),
              const Spacer(),
              Icon(
                clue.isShared
                    ? Icons.check_circle_rounded
                    : Icons.visibility_off_rounded,
                size: 22,
                color: clue.isShared
                    ? MindMeshTheme.mintGreenDark
                    : MindMeshTheme.berryPurpleDark,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            clue.text,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          if (clue.isShared)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: MindMeshTheme.mintGreenDark,
                  width: 2.2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.check_rounded,
                    size: 20,
                    color: MindMeshTheme.mintGreenDark,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Popped onto the Board!',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: MindMeshTheme.mintGreenDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            )
          else
            PartyButton(
              label: isSharing ? 'Sharing...' : 'Share to Board!',
              icon: Icons.upload_rounded,
              color: MindMeshTheme.berryPurple,
              shadowColor: MindMeshTheme.berryPurpleDark,
              isLoading: isSharing,
              onPressed: shareDisabled ? null : onShare,
            ),
        ],
      ),
    );
  }
}

class _FinalAnswerPanel extends StatelessWidget {
  const _FinalAnswerPanel({
    required this.options,
    required this.selectedIndex,
    required this.isSubmitting,
    required this.onSelect,
    required this.onSubmit,
  });

  final List<String> options;
  final int? selectedIndex;
  final bool isSubmitting;
  final ValueChanged<int> onSelect;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PartyCard(
      color: MindMeshTheme.cardMint,
      padding: const EdgeInsets.all(18),
      shadowOffset: 6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.celebration_rounded,
                color: MindMeshTheme.mintGreenDark,
                size: 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'All pieces found! Pick together!',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Chat it out — any player can lock in the team’s guess!',
            style: theme.textTheme.bodySmall?.copyWith(
              color: MindMeshTheme.inkSoft,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < options.length; i++) ...[
            GestureDetector(
              onTap: isSubmitting ? null : () => onSelect(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: selectedIndex == i
                      ? MindMeshTheme.sunnyYellow
                      : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: MindMeshTheme.ink,
                    width: selectedIndex == i ? 3.0 : 2.2,
                  ),
                  boxShadow: selectedIndex == i
                      ? const [
                          BoxShadow(
                            color: MindMeshTheme.ink,
                            offset: Offset(0, 3),
                            blurRadius: 0,
                          ),
                        ]
                      : const [],
                ),
                child: Row(
                  children: [
                    Icon(
                      selectedIndex == i
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: MindMeshTheme.ink,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        options[i],
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 4),
          PartyButton(
            label: isSubmitting ? 'Submitting...' : 'Submit Final Answer!',
            icon: Icons.lock_rounded,
            color: MindMeshTheme.mintGreen,
            shadowColor: MindMeshTheme.mintGreenDark,
            isLoading: isSubmitting,
            onPressed: selectedIndex != null && !isSubmitting ? onSubmit : null,
          ),
        ],
      ),
    );
  }
}
