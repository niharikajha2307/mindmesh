// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../theme/mindmesh_theme.dart';
import '../providers/game_providers.dart';
import '../widgets/party_widgets.dart';

/// Playful waiting room showing join code, mission preview, and live squad.
class WaitingRoomScreen extends ConsumerWidget {
  const WaitingRoomScreen({super.key});

  Future<void> _copyCode(BuildContext context, String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Code $code copied! Share it with friends!')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(roomSessionProvider);
    if (session == null) return const SizedBox.shrink();

    final room = session.room;
    final players = room.players;
    final theme = Theme.of(context);
    final enoughPlayers = players.length >= 2;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Lobby'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Center(
              child: _LiveBadge(connected: session.isLiveConnected),
            ),
          ),
          IconButton(
            tooltip: 'Refresh squad',
            onPressed: session.isRefreshing
                ? null
                : () => ref.read(roomSessionProvider.notifier).refreshRoom(),
            icon: session.isRefreshing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.refresh_rounded),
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
                  _CodeCard(
                    code: room.code,
                    onCopy: () => _copyCode(context, room.code),
                  ),
                  const SizedBox(height: 16),
                  PartyCard(
                    color: MindMeshTheme.cardYellow,
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const PartyBadge(
                          text: 'MYSTERY',
                          background: MindMeshTheme.tangerine,
                          textColor: Colors.white,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          room.mission.title,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          room.mission.question,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: MindMeshTheme.inkSoft,
                            height: 1.38,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (session.errorMessage != null) ...[
                    const SizedBox(height: 14),
                    PartyErrorBanner(message: session.errorMessage!),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        'Squad (${players.length}/${room.maxPlayers})',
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
                      PartyBadge(
                        text: enoughPlayers
                            ? 'Ready to roll!'
                            : 'Need 2+ friends',
                        background: enoughPlayers
                            ? MindMeshTheme.mintGreen
                            : MindMeshTheme.cardSurface,
                        textColor: enoughPlayers
                            ? Colors.white
                            : MindMeshTheme.ink,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (players.isEmpty)
                    PartyCard(
                      child: Text(
                        'Waiting for your friends...',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: MindMeshTheme.inkSoft,
                        ),
                      ),
                    )
                  else
                    for (var i = 0; i < players.length; i++) ...[
                      SlideInPlayer(
                        key: ValueKey('player-${players[i].id}'),
                        index: i,
                        child: _PlayerCard(
                          player: players[i],
                          isYou: players[i].id == session.playerId,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  const SizedBox(height: 14),
                  if (session.actionError != null) ...[
                    GentleShake(
                      key: ValueKey(session.actionError),
                      child: PartyErrorBanner(message: session.actionError!),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (session.isHost) ...[
                    PartyButton(
                      label: session.isStartingMission
                          ? 'Dealing Clues...'
                          : enoughPlayers
                          ? 'Start Mission!'
                          : 'Waiting for your friends...',
                      icon: Icons.play_arrow_rounded,
                      color: MindMeshTheme.mintGreen,
                      shadowColor: MindMeshTheme.mintGreenDark,
                      isLoading: session.isStartingMission,
                      onPressed:
                          enoughPlayers &&
                              players.length <= room.maxPlayers &&
                              !session.isStartingMission
                          ? () => ref
                                .read(roomSessionProvider.notifier)
                                .startMission()
                          : null,
                    ),
                    const SizedBox(height: 12),
                  ] else ...[
                    PartyCard(
                      color: MindMeshTheme.cardLavender,
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.hourglass_top_rounded,
                            color: MindMeshTheme.berryPurple,
                            size: 26,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Waiting for your host to kick things off...',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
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

class _LiveBadge extends StatelessWidget {
  const _LiveBadge({required this.connected});

  final bool connected;

  @override
  Widget build(BuildContext context) {
    final dotColor = connected
        ? MindMeshTheme.mintGreen
        : MindMeshTheme.sunnyYellow;
    return PartyBadge(
      text: connected ? 'LIVE' : 'SYNC',
      background: Colors.white,
      textColor: MindMeshTheme.ink,
      leading: Container(
        width: 9,
        height: 9,
        decoration: BoxDecoration(
          color: dotColor,
          shape: BoxShape.circle,
          border: Border.all(color: MindMeshTheme.ink, width: 1.5),
        ),
      ),
    );
  }
}

class _CodeCard extends StatelessWidget {
  const _CodeCard({required this.code, required this.onCopy});

  final String code;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PartyCard(
      color: MindMeshTheme.sunnyYellow,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      shadowOffset: 6,
      child: Column(
        children: [
          const PartyBadge(
            text: 'INVITE YOUR SQUAD',
            background: Colors.white,
            textColor: MindMeshTheme.ink,
            letterSpacing: 1.2,
          ),
          const SizedBox(height: 10),
          Text(
            code,
            style: theme.textTheme.displayMedium?.copyWith(
              color: MindMeshTheme.ink,
              fontWeight: FontWeight.w700,
              letterSpacing: 12,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 190,
            child: PartyButton(
              label: 'Copy Code',
              icon: Icons.copy_rounded,
              color: MindMeshTheme.skyBlue,
              shadowColor: MindMeshTheme.skyBlueDark,
              height: 44,
              onPressed: onCopy,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlayerCard extends StatelessWidget {
  const _PlayerCard({required this.player, required this.isYou});

  final PlayerSummary player;
  final bool isYou;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PartyCard(
      color: isYou ? MindMeshTheme.cardMint : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      borderRadius: 20,
      shadowOffset: 4,
      child: Row(
        children: [
          PartyAvatar(
            seed: player.id,
            nickname: player.nickname,
            size: 46,
            showCrown: player.isHost,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              isYou ? '${player.nickname} (You)' : player.nickname,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (player.isHost)
            const PartyBadge(
              text: 'HOST',
              background: MindMeshTheme.sunnyYellow,
              textColor: MindMeshTheme.ink,
            )
          else if (isYou)
            const PartyBadge(
              text: 'YOU',
              background: MindMeshTheme.mintGreen,
              textColor: Colors.white,
            ),
        ],
      ),
    );
  }
}
