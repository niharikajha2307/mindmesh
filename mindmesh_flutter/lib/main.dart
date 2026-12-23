// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import 'client.dart';
import 'features/game/providers/game_providers.dart';
import 'features/game/screens/home_screen.dart';
import 'features/game/screens/mission_screen.dart';
import 'features/game/screens/results_screen.dart';
import 'features/game/screens/waiting_room_screen.dart';
import 'theme/mindmesh_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: MindMeshApp()));
}

class MindMeshApp extends ConsumerWidget {
  const MindMeshApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final restore = ref.watch(sessionRestoreProvider);
    final session = ref.watch(roomSessionProvider);

    Widget home;
    if (restore.isLoading) {
      home = const _RestoringScreen();
    } else if (session == null) {
      home = const HomeScreen();
    } else if (session.room.status == RoomStatus.lobby) {
      home = const WaitingRoomScreen();
    } else if (session.room.status == RoomStatus.finished) {
      home = const ResultsScreen();
    } else {
      home = const MissionScreen();
    }

    return MaterialApp(
      title: 'MindMesh',
      debugShowCheckedModeBanner: false,
      theme: MindMeshTheme.dark(),
      darkTheme: MindMeshTheme.dark(),
      themeMode: ThemeMode.dark,
      home: home,
    );
  }
}

class _RestoringScreen extends StatelessWidget {
  const _RestoringScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text(
              'Rejoining your room...',
              style: TextStyle(color: MindMeshTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
