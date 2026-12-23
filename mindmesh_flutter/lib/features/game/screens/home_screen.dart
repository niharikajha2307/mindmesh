// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../theme/mindmesh_theme.dart';
import '../providers/game_providers.dart';
import '../widgets/party_widgets.dart';

enum _EntryMode { create, join }

/// Playful party-game home screen to create or join a MindMesh room.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _nicknameController = TextEditingController();
  final _codeController = TextEditingController();

  _EntryMode _mode = _EntryMode.create;
  int? _selectedMissionId;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nicknameController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _handleCreate(List<MissionSummary> missions) async {
    final nickname = _nicknameController.text.trim();
    if (nickname.isEmpty) {
      setState(() => _errorMessage = 'Pick a fun nickname first!');
      return;
    }

    final missionId = _selectedMissionId ?? missions.firstOrNull?.id;
    if (missionId == null) {
      setState(() => _errorMessage = 'Pick a mystery mission first!');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final error = await ref
        .read(roomSessionProvider.notifier)
        .createRoom(nickname: nickname, missionId: missionId);

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _errorMessage = error;
    });
  }

  Future<void> _handleJoin() async {
    final nickname = _nicknameController.text.trim();
    final code = _codeController.text.trim().toUpperCase();

    if (nickname.isEmpty) {
      setState(() => _errorMessage = 'Pick a fun nickname first!');
      return;
    }
    if (!RegExp(r'^[A-Z]{4}$').hasMatch(code)) {
      setState(() => _errorMessage = 'Type the 4-letter room code (A–Z)!');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final error = await ref
        .read(roomSessionProvider.notifier)
        .joinRoom(code: code, nickname: nickname);

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _errorMessage = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final missionsAsync = ref.watch(missionsProvider);
    final theme = Theme.of(context);
    final previewName = _nicknameController.text.trim();

    return Scaffold(
      body: PartyBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 22,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHeader(theme),
                    const SizedBox(height: 22),
                    PartyCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              PartyAvatar(
                                seed: previewName.isEmpty ? 1 : 0,
                                nickname: previewName.isEmpty
                                    ? 'Friend'
                                    : previewName,
                                size: 46,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Your Nickname',
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                    Text(
                                      'That avatar is yours!',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: MindMeshTheme.inkSoft,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _nicknameController,
                            textInputAction: TextInputAction.next,
                            maxLength: 24,
                            onChanged: (_) => setState(() {}),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'e.g. Aarav, Priya, Sam',
                              counterText: '',
                              prefixIcon: Icon(Icons.face_retouching_natural),
                            ),
                          ),
                          const SizedBox(height: 18),
                          _buildModeToggle(theme),
                          const SizedBox(height: 18),
                          if (_mode == _EntryMode.create)
                            _buildCreateSection(theme, missionsAsync)
                          else
                            _buildJoinSection(theme),
                          if (_errorMessage != null) ...[
                            const SizedBox(height: 16),
                            GentleShake(
                              key: ValueKey(_errorMessage),
                              child: PartyErrorBanner(message: _errorMessage!),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Column(
      children: [
        Transform.rotate(
          angle: -0.05,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: MindMeshTheme.sunnyYellow,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: MindMeshTheme.ink, width: 3.2),
              boxShadow: const [
                BoxShadow(
                  color: MindMeshTheme.ink,
                  offset: Offset(0, 6),
                  blurRadius: 0,
                ),
              ],
            ),
            child: const Icon(
              Icons.extension_rounded,
              size: 40,
              color: MindMeshTheme.ink,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'MindMesh',
          textAlign: TextAlign.center,
          style: theme.textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            shadows: const [
              Shadow(
                color: MindMeshTheme.ink,
                offset: Offset(0, 4),
                blurRadius: 0,
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const PartyBadge(
          text: 'TEAM MYSTERY PARTY!',
          background: MindMeshTheme.cardYellow,
          textColor: MindMeshTheme.ink,
          leading: Icon(
            Icons.auto_awesome_rounded,
            size: 16,
            color: MindMeshTheme.tangerine,
          ),
        ),
      ],
    );
  }

  Widget _buildModeToggle(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: MindMeshTheme.cardSoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: MindMeshTheme.ink, width: 2.4),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ModeTab(
              label: 'Host Game',
              icon: Icons.celebration_rounded,
              selected: _mode == _EntryMode.create,
              selectedColor: MindMeshTheme.skyBlue,
              onTap: () => setState(() {
                _mode = _EntryMode.create;
                _errorMessage = null;
              }),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _ModeTab(
              label: 'Join Room',
              icon: Icons.group_add_rounded,
              selected: _mode == _EntryMode.join,
              selectedColor: MindMeshTheme.berryPurple,
              onTap: () => setState(() {
                _mode = _EntryMode.join;
                _errorMessage = null;
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreateSection(
    ThemeData theme,
    AsyncValue<List<MissionSummary>> missionsAsync,
  ) {
    return missionsAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 28),
        child: Center(
          child: CircularProgressIndicator(color: MindMeshTheme.skyBlue),
        ),
      ),
      error: (error, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PartyErrorBanner(message: formatGameError(error)),
          const SizedBox(height: 12),
          PartyOutlinedButton(
            label: 'Try Again',
            icon: Icons.refresh_rounded,
            onPressed: () => ref.invalidate(missionsProvider),
          ),
        ],
      ),
      data: (missions) {
        if (missions.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: MindMeshTheme.cardYellow,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: MindMeshTheme.ink, width: 2.2),
                ),
                child: Text(
                  'No mysteries found yet! Tap retry in a moment.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              PartyOutlinedButton(
                label: 'Retry',
                icon: Icons.refresh_rounded,
                onPressed: () => ref.invalidate(missionsProvider),
              ),
            ],
          );
        }

        final selectedId = _selectedMissionId ?? missions.first.id;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Pick a Mystery',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            for (var i = 0; i < missions.length; i++) ...[
              _MissionCard(
                mission: missions[i],
                index: i,
                selected: missions[i].id == selectedId,
                onTap: () => setState(() {
                  _selectedMissionId = missions[i].id;
                  _errorMessage = null;
                }),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 8),
            PartyButton(
              label: _isSubmitting ? 'Creating Room...' : 'Let’s Play!',
              icon: Icons.rocket_launch_rounded,
              color: MindMeshTheme.mintGreen,
              shadowColor: MindMeshTheme.mintGreenDark,
              isLoading: _isSubmitting,
              onPressed: _isSubmitting ? null : () => _handleCreate(missions),
            ),
          ],
        );
      },
    );
  }

  Widget _buildJoinSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '4-Letter Join Code',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _codeController,
          textAlign: TextAlign.center,
          textCapitalization: TextCapitalization.characters,
          maxLength: 4,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
            _UpperCaseFormatter(),
          ],
          onSubmitted: (_) => _isSubmitting ? null : _handleJoin(),
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 12,
            color: MindMeshTheme.berryPurpleDark,
          ),
          decoration: const InputDecoration(
            hintText: 'ABCD',
            counterText: '',
            fillColor: MindMeshTheme.cardLavender,
          ),
        ),
        const SizedBox(height: 16),
        PartyButton(
          label: _isSubmitting ? 'Hopping In...' : 'Join the Squad!',
          icon: Icons.login_rounded,
          color: MindMeshTheme.berryPurple,
          shadowColor: MindMeshTheme.berryPurpleDark,
          isLoading: _isSubmitting,
          onPressed: _isSubmitting ? null : _handleJoin,
        ),
      ],
    );
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? selectedColor : Colors.transparent,
          borderRadius: BorderRadius.circular(13),
          border: selected
              ? Border.all(color: MindMeshTheme.ink, width: 2.2)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? Colors.white : MindMeshTheme.inkSoft,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : MindMeshTheme.inkSoft,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MissionCard extends StatelessWidget {
  const _MissionCard({
    required this.mission,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  final MissionSummary mission;
  final int index;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = index.isEven
        ? MindMeshTheme.skyBlue
        : MindMeshTheme.tangerine;
    final tint = selected
        ? (index.isEven ? MindMeshTheme.cardSoft : MindMeshTheme.cardYellow)
        : Colors.white;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: tint,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: MindMeshTheme.ink,
            width: selected ? 3.0 : 2.2,
          ),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: MindMeshTheme.ink,
                    offset: Offset(0, 4),
                    blurRadius: 0,
                  ),
                ]
              : const [],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: selected ? accent : MindMeshTheme.cardSoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: MindMeshTheme.ink, width: 2),
              ),
              child: Icon(
                index.isEven ? Icons.wifi_off_rounded : Icons.emoji_events,
                color: selected ? Colors.white : MindMeshTheme.inkSoft,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mission.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    mission.question,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: MindMeshTheme.inkSoft,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              const Padding(
                padding: EdgeInsets.only(left: 6, top: 2),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: MindMeshTheme.mintGreen,
                  size: 24,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}
