// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../theme/mindmesh_theme.dart';
import '../providers/game_providers.dart';

/// Shows the mission question, live 4-slot shared board, and secret clue cards.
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
      builder: (dialogContext) => AlertDialog(
        backgroundColor: MindMeshTheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: MindMeshTheme.border),
        ),
        title: const Text('Submit Final Answer?'),
        content: Text(
          'Your whole team will lock in:\n\n“${options[index]}”\n\nThis finishes the room and cannot be changed.',
          style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(
            color: MindMeshTheme.textSecondary,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Confirm & Submit'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await ref.read(roomSessionProvider.notifier).submitAnswer(index);
    }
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
    final sharedBySlot = {for (final c in room.sharedClues) c.slotNumber: c};
    final sharedCount = room.sharedClues.length;
    final totalClues = room.totalClues;
    final allShared = sharedCount >= totalClues;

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
                      const Spacer(),
                      _LiveStatusPill(connected: session.isLiveConnected),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
                if (session.errorMessage != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFF59E0B).withValues(alpha: 0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.wifi_off_rounded,
                          size: 18,
                          color: Color(0xFFF59E0B),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            session.errorMessage!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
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
                      Icons.dashboard_rounded,
                      size: 20,
                      color: MindMeshTheme.accentBlue,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Shared Board',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: allShared
                            ? MindMeshTheme.success.withValues(alpha: 0.2)
                            : MindMeshTheme.accentBlue.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: allShared
                              ? MindMeshTheme.success.withValues(alpha: 0.6)
                              : MindMeshTheme.accentBlue.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Text(
                        '$sharedCount of $totalClues pieces found',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: allShared
                              ? MindMeshTheme.success
                              : MindMeshTheme.accentBlue,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: totalClues == 0 ? 0 : sharedCount / totalClues,
                    minHeight: 8,
                    backgroundColor: MindMeshTheme.surfaceElevated,
                    color: allShared
                        ? MindMeshTheme.success
                        : MindMeshTheme.accentBlue,
                  ),
                ),
                const SizedBox(height: 14),
                for (var slot = 1; slot <= totalClues; slot++) ...[
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    child: _BoardSlotCard(
                      key: ValueKey('slot-$slot-${sharedBySlot[slot] != null}'),
                      slotNumber: slot,
                      clue: sharedBySlot[slot],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                if (allShared) ...[
                  const SizedBox(height: 10),
                  _FinalAnswerPanel(
                    options: room.mission.options,
                    selectedIndex: _selectedOptionIndex,
                    isSubmitting: session.isSubmittingAnswer,
                    onSelect: (index) =>
                        setState(() => _selectedOptionIndex = index),
                    onSubmit: () => _confirmAndSubmit(room.mission.options),
                  ),
                ],
                const SizedBox(height: 24),
                if (session.actionError != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: MindMeshTheme.danger.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: MindMeshTheme.danger.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      session.actionError!,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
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
                  'Tap Share to Board to reveal a piece live on every teammate’s screen.',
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
                            'With 5 players and 4 clue pieces, 4 teammates share clues and you help spot the answer on the live board above!',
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

class _LiveStatusPill extends StatelessWidget {
  const _LiveStatusPill({required this.connected});

  final bool connected;

  @override
  Widget build(BuildContext context) {
    final color = connected ? MindMeshTheme.success : const Color(0xFFF59E0B);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            connected ? 'LIVE' : 'RECONNECTING',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _BoardSlotCard extends StatelessWidget {
  const _BoardSlotCard({
    super.key,
    required this.slotNumber,
    required this.clue,
  });

  final int slotNumber;
  final ClueView? clue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final revealed = clue != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: revealed
            ? MindMeshTheme.accentBlue.withValues(alpha: 0.14)
            : MindMeshTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: revealed
              ? MindMeshTheme.accentBlue.withValues(alpha: 0.6)
              : MindMeshTheme.border,
          width: revealed ? 1.5 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: revealed
                  ? MindMeshTheme.accentBlue
                  : MindMeshTheme.surfaceElevated,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$slotNumber',
              style: theme.textTheme.labelLarge?.copyWith(
                color: revealed ? Colors.white : MindMeshTheme.textSecondary,
                fontWeight: FontWeight.w800,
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
                      height: 1.4,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      'Waiting for piece #$slotNumber to be shared...',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: MindMeshTheme.textSecondary,
                        fontStyle: FontStyle.italic,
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
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            MindMeshTheme.accentViolet.withValues(
              alpha: clue.isShared ? 0.1 : 0.2,
            ),
            MindMeshTheme.surface,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: clue.isShared
              ? MindMeshTheme.success.withValues(alpha: 0.5)
              : MindMeshTheme.accentViolet.withValues(alpha: 0.55),
          width: 1.4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
              Icon(
                clue.isShared
                    ? Icons.check_circle_rounded
                    : Icons.shield_outlined,
                size: 18,
                color: clue.isShared
                    ? MindMeshTheme.success
                    : MindMeshTheme.accentViolet,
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
          const SizedBox(height: 16),
          if (clue.isShared)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: MindMeshTheme.success.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.check_rounded,
                    size: 18,
                    color: MindMeshTheme.success,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Shared to Board',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: MindMeshTheme.success,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            )
          else
            FilledButton.icon(
              onPressed: shareDisabled ? null : onShare,
              style: FilledButton.styleFrom(
                backgroundColor: MindMeshTheme.accentViolet,
              ),
              icon: isSharing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.upload_rounded),
              label: Text(isSharing ? 'Sharing...' : 'Share to Board'),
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
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: MindMeshTheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: MindMeshTheme.success.withValues(alpha: 0.6),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: MindMeshTheme.success,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'All pieces found! Choose the team answer',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Agree with your teammates, then any player can lock in the final answer.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: MindMeshTheme.textSecondary,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < options.length; i++) ...[
            Material(
              color: selectedIndex == i
                  ? MindMeshTheme.accentBlue.withValues(alpha: 0.18)
                  : MindMeshTheme.surfaceElevated,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: isSubmitting ? null : () => onSelect(i),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selectedIndex == i
                          ? MindMeshTheme.accentBlue
                          : MindMeshTheme.border,
                      width: selectedIndex == i ? 1.8 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selectedIndex == i
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                        color: selectedIndex == i
                            ? MindMeshTheme.accentBlue
                            : MindMeshTheme.textSecondary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          options[i],
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 4),
          FilledButton.icon(
            onPressed: selectedIndex != null && !isSubmitting ? onSubmit : null,
            style: FilledButton.styleFrom(
              backgroundColor: MindMeshTheme.success,
              foregroundColor: const Color(0xFF062010),
            ),
            icon: isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Color(0xFF062010),
                    ),
                  )
                : const Icon(Icons.lock_rounded),
            label: Text(
              isSubmitting ? 'Submitting...' : 'Submit Final Answer',
            ),
          ),
        ],
      ),
    );
  }
}
