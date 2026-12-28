import 'package:flutter/material.dart';

import 'game_theme.dart';
import 'l10n/app_language.dart';
import 'l10n/strings.dart';
import 'models/shop_cosmetic.dart';
import 'screens/home_screen.dart';
import 'services/analytics_service.dart';
import 'services/data_loader.dart';
import 'services/notification_service.dart';
import 'services/progress_store.dart';
import 'services/sound_service.dart';
import 'widgets/retro/gach_bong_background.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AnalyticsService.init();
  await _boot();
}

Future<void> _boot() async {
  runApp(const MaterialApp(
      debugShowCheckedModeBanner: false, home: _LoadingScreen()));
  try {
    final store = await ProgressStore.load();
    activeTileTheme.value = store.activeTileColor;
    final vi = await DataLoader.load(lang: 'vi');
    GameData? en;
    try {
      en = await DataLoader.load(lang: 'en');
    } catch (error) {
      debugPrint('[BOOT] en data missing, fallback to vi: $error');
    }
    // Ngôn ngữ khởi tạo: theo lựa chọn đã lưu; nếu chưa chọn thì theo máy.
    final deviceLang =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    appLanguage.value =
        store.languageOrNull ?? (deviceLang == 'en' ? 'en' : 'vi');
    runApp(TiemVuiApp(store: store, dataByLang: {
      'vi': vi,
      'en': en ?? vi,
    }));
    if (store.musicEnabled) await SoundService.startBackground();
    await NotificationService.syncReminders(
      enabled: store.reminderEnabled,
      streakDays: store.streakDays,
    );
  } catch (error, stack) {
    debugPrint('[BOOT] load failed: $error\n$stack');
    runApp(const MaterialApp(
        debugShowCheckedModeBanner: false, home: _ErrorScreen()));
  }
}

class _LoadingScreen extends StatefulWidget {
  const _LoadingScreen();

  @override
  State<_LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<_LoadingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GameColors.cream,
      body: GachBongBackground(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ảnh chân dung Bà Tư đồng bộ với icon ứng dụng
              Container(
                width: 108,
                height: 108,
                decoration: BoxDecoration(
                  color: GameColors.paper,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: GameColors.woodDark, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: GameColors.ink.withValues(alpha: 0.22),
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(17),
                  child: Image.asset(
                    'assets/icon/app_icon.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
                decoration: BoxDecoration(
                  color: GameColors.woodDark,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: GameColors.wood, width: 2.5),
                  boxShadow: [
                    BoxShadow(
                      color: GameColors.ink.withValues(alpha: 0.22),
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Tiệm Bà Tư',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: GameColors.paper,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(height: 1.5, width: 130, color: GameColors.cream),
                    const SizedBox(height: 4),
                    const Text(
                      'TẠP HÓA · TỪ 1995',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 10,
                        letterSpacing: 2.5,
                        fontWeight: FontWeight.w700,
                        color: GameColors.cream,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🏪', style: TextStyle(fontSize: 56)),
              const SizedBox(height: 12),
              const Text('Không tải được dữ liệu trò chơi.',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              const Text('Vui lòng thử lại.',
                  style: TextStyle(fontSize: 14, color: Colors.black54)),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _boot,
                child: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TiemVuiApp extends StatefulWidget {
  final ProgressStore store;
  final Map<String, GameData> dataByLang;

  const TiemVuiApp({super.key, required this.store, required this.dataByLang});

  @override
  State<TiemVuiApp> createState() => _TiemVuiAppState();
}

class _TiemVuiAppState extends State<TiemVuiApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    appLanguage.addListener(_onLanguageChanged);
  }

  @override
  void dispose() {
    appLanguage.removeListener(_onLanguageChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _onLanguageChanged() {
    if (mounted) setState(() {});
  }

  GameData get _data =>
      widget.dataByLang[appLanguage.value] ?? widget.dataByLang['vi']!;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        SoundService.pauseForLifecycle();
      case AppLifecycleState.resumed:
        if (widget.store.musicEnabled) {
          SoundService.resumeFromLifecycle();
        }
      case AppLifecycleState.inactive:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    s = appLanguage.value == 'en' ? const StringsEn() : const StringsVi();
    final navObserver = AnalyticsService.observer;
    return MaterialApp(
      title: s.appTitle,
      debugShowCheckedModeBanner: false,
      theme: GameTheme.data,
      navigatorObservers: [if (navObserver != null) navObserver],
      home: HomeScreen(
        key: ValueKey(appLanguage.value),
        data: _data,
        store: widget.store,
      ),
    );
  }
}
