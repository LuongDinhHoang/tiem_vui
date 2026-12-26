import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/retro/gach_bong_background.dart';
import 'game_screen.dart';

class TutorialDoneScreen extends StatefulWidget {
  final GameData data;
  final ProgressStore store;

  const TutorialDoneScreen({
    super.key,
    required this.data,
    required this.store,
  });

  @override
  State<TutorialDoneScreen> createState() => _TutorialDoneScreenState();
}

class _TutorialDoneScreenState extends State<TutorialDoneScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: TutorialDoneScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GachBongBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SceneBanner(kind: SceneKind.welcome),
                  const SizedBox(height: 12),
                  const Text(
                    'Tập xong rồi!',
                    style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 30,
                        fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Giờ là ca thật: 5 khách mỗi ca, mỗi khách 30 giây. '
                      'Trả lời đúng càng nhanh, điểm càng cao!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 17, height: 1.4),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: GameColors.brick,
                      minimumSize: const Size(240, 56),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (_) => GameScreen(
                                data: widget.data, store: widget.store))),
                    child: const Text('Bắt đầu ca đầu tiên',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w800)),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Về nhà'),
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
