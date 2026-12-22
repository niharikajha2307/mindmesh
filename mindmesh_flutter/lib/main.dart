// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'features/game/providers/game_providers.dart';
import 'features/game/screens/home_screen.dart';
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
    final session = ref.watch(roomSessionProvider);

    return MaterialApp(
      title: 'MindMesh',
      debugShowCheckedModeBanner: false,
      theme: MindMeshTheme.dark(),
      darkTheme: MindMeshTheme.dark(),
      themeMode: ThemeMode.dark,
      home: session == null ? const HomeScreen() : const WaitingRoomScreen(),
    );
  }
}
