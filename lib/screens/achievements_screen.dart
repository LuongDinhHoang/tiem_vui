import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../services/progress_store.dart';
import '../widgets/retro/gach_bong_background.dart';

class AchievementsScreen extends StatefulWidget {
  final ProgressStore store;

  const AchievementsScreen({super.key, required this.store});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('[PAGE] init: AchievementsScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GameColors.paper,
        foregroundColor: GameColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text('Thành tích',
            style: TextStyle(
                fontFamily: 'serif',
                fontSize: 21,
                fontWeight: FontWeight.w800)),
        shape: const Border(
            bottom: BorderSide(color: GameColors.woodDark, width: 3)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(5),
          child: Container(height: 5, color: GameColors.wood),
        ),
      ),
      body: GachBongBackground(
        child: LayoutBuilder(builder: (context, constraints) {
          final scale = uiScaleFor(constraints.biggest);
          return ListView(
            padding: EdgeInsets.all(14 * scale),
            children: [
              _streakBanner(scale),
              SizedBox(height: 14 * scale),
              _sectionTitle('Nhiệm vụ hôm nay', scale),
              SizedBox(height: 8 * scale),
              _quest('Phục vụ 10 khách', widget.store.dailyCorrect.clamp(0, 10), 10,
                  'q1', scale),
              _quest('Một ca đạt 400 điểm', widget.store.dailyBestScore.clamp(0, 400),
                  400, 'q2', scale),
              _quest('Mở một món mới', widget.store.dailyNewItems.clamp(0, 1), 1, 'q3',
                  scale),
              SizedBox(height: 16 * scale),
              _sectionTitle('Huy hiệu', scale),
              SizedBox(height: 8 * scale),
              _badges(scale),
            ],
          );
        }),
      ),
    );
  }

  Widget _streakBanner(double scale) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 14 * scale),
      decoration: BoxDecoration(
        color: GameColors.brick,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.woodDark, width: 2),
      ),
      child: Row(
        children: [
          Text('🔥', style: TextStyle(fontSize: 26 * scale)),
          SizedBox(width: 10 * scale),
          Expanded(
            child: Text(
              'Chuỗi ${widget.store.streakDays} ngày chơi liên tiếp',
              style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18 * scale,
                  fontWeight: FontWeight.w800,
                  color: GameColors.paper),
            ),
          ),
          Row(children: [
            Text('🪙',
                style: TextStyle(fontSize: 20 * scale)),
            SizedBox(width: 4 * scale),
            Text('${widget.store.coins}',
                style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 18 * scale,
                    fontWeight: FontWeight.w800,
                    color: GameColors.paper)),
          ]),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text, double scale) {
    return Text(text,
        style: TextStyle(
            fontFamily: 'serif',
            fontSize: 19 * scale,
            fontWeight: FontWeight.w800,
            color: GameColors.primary));
  }

  Widget _quest(String label, int value, int goal, String id, double scale) {
    final done = widget.store.dailyClaimed.contains(id);
    return Container(
      margin: EdgeInsets.only(bottom: 8 * scale),
      padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 10 * scale),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: done ? GameColors.green : GameColors.wood, width: 2),
      ),
      child: Row(
        children: [
          Text(done ? '✅' : '⬜',
              style: TextStyle(fontSize: 18 * scale)),
          SizedBox(width: 8 * scale),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 15 * scale, fontWeight: FontWeight.w700)),
                SizedBox(height: 4 * scale),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: goal == 0 ? 0 : (value / goal).clamp(0.0, 1.0),
                    minHeight: 8 * scale,
                    backgroundColor: GameColors.cream,
                    color: done ? GameColors.green : GameColors.brick,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10 * scale),
          Text('$value/$goal',
              style: TextStyle(
                  fontSize: 13 * scale,
                  fontWeight: FontWeight.w700,
                  color: GameColors.dim)),
        ],
      ),
    );
  }

  Widget _badges(double scale) {
    final badges = <(String, String, bool)>[
      ('🌟', 'Khách đầu tiên', widget.store.totalCorrect >= 1),
      ('👥', 'Chục khách', widget.store.totalCorrect >= 10),
      ('💯', 'Trăm khách', widget.store.totalCorrect >= 100),
      ('🏪', 'Chủ tiệm giỏi', widget.store.unlockedItemCount >= 30),
      ('🔥', 'Chuỗi 3 ngày', widget.store.streakDays >= 3),
      ('🏆', 'Kỷ lục 500', widget.store.highScore >= 500),
    ];
    return Wrap(
      spacing: 10 * scale,
      runSpacing: 10 * scale,
      children: [
        for (final b in badges) _badgeTile(b.$1, b.$2, b.$3, scale),
      ],
    );
  }

  Widget _badgeTile(String emoji, String label, bool unlocked, double scale) {
    return Container(
      width: 104 * scale,
      padding: EdgeInsets.symmetric(vertical: 10 * scale, horizontal: 6 * scale),
      decoration: BoxDecoration(
        color: unlocked ? GameColors.paper : GameColors.cream,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: unlocked ? GameColors.brick : GameColors.dim, width: 2),
      ),
      child: Column(
        children: [
          Opacity(
            opacity: unlocked ? 1 : 0.35,
            child: Text(emoji, style: TextStyle(fontSize: 26 * scale)),
          ),
          SizedBox(height: 4 * scale),
          Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 12 * scale,
                  fontWeight: FontWeight.w700,
                  color: unlocked ? GameColors.ink : GameColors.dim)),
        ],
      ),
    );
  }
}
