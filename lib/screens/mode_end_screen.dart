import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/game_mode.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../widgets/retro/retro_button.dart';
import 'game_screen.dart';

class ModeEndScreen extends StatefulWidget {
  final GameMode mode;
  final GameData data;
  final ProgressStore store;
  final int score;
  final int correctCount;
  final int best;
  final bool record;
  final int coinsEarned;
  final List<String> quests;

  const ModeEndScreen({
    super.key,
    required this.mode,
    required this.data,
    required this.store,
    required this.score,
    required this.correctCount,
    required this.best,
    required this.record,
    this.coinsEarned = 0,
    this.quests = const [],
  });

  @override
  State<ModeEndScreen> createState() => _ModeEndScreenState();
}

class _ModeEndScreenState extends State<ModeEndScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: ModeEndScreen (mode: ${widget.mode.name})');
  }

  String get _title =>
      widget.mode == GameMode.blitz ? 'Hết 60 giây!' : 'Hết mạng rồi!';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GachBongBackground(
        child: SafeArea(
          child: LayoutBuilder(builder: (context, constraints) {
            final scale = uiScaleFor(constraints.biggest);
            return SingleChildScrollView(
              padding: EdgeInsets.all(16 * scale),
              child: Column(
                children: [
                  SizedBox(height: 8 * scale),
                  const SceneBanner(kind: SceneKind.closing),
                  SizedBox(height: 12 * scale),
                  Text(_title,
                      style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 30 * scale,
                          fontWeight: FontWeight.w900,
                          color: GameColors.brick)),
                  SizedBox(height: 10 * scale),
                  Text('Điểm: ${widget.score}',
                      style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 34 * scale,
                          fontWeight: FontWeight.w900,
                          color: GameColors.primary)),
                  SizedBox(height: 6 * scale),
                  Text(
                    widget.mode == GameMode.endless
                        ? 'Phục vụ đúng ${widget.correctCount} khách'
                        : 'Trả lời đúng ${widget.correctCount} câu',
                    style: TextStyle(
                        fontSize: 17 * scale, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 4 * scale),
                  Text('Kỷ lục: ${widget.best}',
                      style: TextStyle(
                          fontSize: 14 * scale, color: GameColors.dim)),
                  if (widget.record)
                    Text('🏆 Kỷ lục mới!',
                        style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 17 * scale,
                            fontWeight: FontWeight.w800,
                            color: GameColors.brick)),
                  SizedBox(height: 10 * scale),
                  if (widget.coinsEarned > 0) _coinsChip(scale),
                  if (widget.quests.isNotEmpty) _questsBox(scale),
                  SizedBox(height: 16 * scale),
                  RetroButton(
                    label: 'Chơi lại',
                    scale: scale,
                    width: 220,
                    fontSize: 20,
                    fill: GameColors.brick,
                    onTap: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (_) => GameScreen(
                                data: widget.data,
                                store: widget.store,
                                mode: widget.mode))),
                  ),
                  SizedBox(height: 10 * scale),
                  RetroButton(
                    label: 'Về nhà',
                    scale: scale,
                    width: 160,
                    fontSize: 16,
                    fill: GameColors.paper,
                    textColor: GameColors.primary,
                    onTap: () => Navigator.of(context)
                        .popUntil((route) => route.isFirst),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _coinsChip(double scale) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14 * scale, vertical: 8 * scale),
      decoration: BoxDecoration(
        color: GameColors.yellow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: GameColors.woodDark, width: 2),
      ),
      child: Text('🪙 +${widget.coinsEarned} xu',
          style: TextStyle(
              fontFamily: 'serif',
              fontSize: 17 * scale,
              fontWeight: FontWeight.w800)),
    );
  }

  Widget _questsBox(double scale) {
    return Container(
      margin: EdgeInsets.only(top: 10 * scale),
      padding: EdgeInsets.all(10 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.wood, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nhiệm vụ hoàn thành:',
              style: TextStyle(
                  fontSize: 13 * scale,
                  fontWeight: FontWeight.w700,
                  color: GameColors.dim)),
          for (final q in widget.quests)
            Text('• $q',
                style: TextStyle(
                    fontSize: 14 * scale, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
