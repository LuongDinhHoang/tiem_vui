import 'package:flutter/material.dart';

import 'game_theme.dart';
import 'screens/home_screen.dart';
import 'services/data_loader.dart';
import 'services/progress_store.dart';
import 'services/sound_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(
      debugShowCheckedModeBanner: false, home: _LoadingScreen()));
  final store = await ProgressStore.load();
  final data = await DataLoader.load();
  runApp(TiemVuiApp(store: store, data: data));
  if (store.soundEnabled) await SoundService.startBackground();
}

class _LoadingScreen extends StatefulWidget {
  const _LoadingScreen();

  @override
  State<_LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<_LoadingScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: _LoadingScreen');
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('🏪', style: TextStyle(fontSize: 56))),
    );
  }
}

class TiemVuiApp extends StatelessWidget {
  final ProgressStore store;
  final GameData data;

  const TiemVuiApp({super.key, required this.store, required this.data});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tiệm Vui',
      debugShowCheckedModeBanner: false,
      theme: GameTheme.data,
      home: HomeScreen(data: data, store: store),
    );
  }
}
