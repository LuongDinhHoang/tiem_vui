import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../services/progress_store.dart';
import '../widgets/coin_icon.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../l10n/strings.dart';

class AchievementsScreen extends StatefulWidget {
  final ProgressStore store;

  const AchievementsScreen({super.key, required this.store});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GameColors.paper,
        foregroundColor: GameColors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(s.achievements,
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
              _sectionTitle(s.statsTitle, scale),
              SizedBox(height: 8 * scale),
              _statsGrid(scale),
              SizedBox(height: 14 * scale),
              _sectionTitle(s.questsToday, scale),
              SizedBox(height: 8 * scale),
              _quest(s.questServe10, widget.store.dailyCorrect.clamp(0, 10), 10,
                  'q1', scale),
              _quest(s.questScore400, widget.store.dailyBestScore.clamp(0, 400),
                  400, 'q2', scale),
              if (widget.store.useStreakQuest)
                _quest(
                    s.questStreak3,
                    widget.store.dailyBestStreak.clamp(0, 3),
                    3,
                    'q3',
                    scale)
              else
                _quest(s.questOpenNew,
                    widget.store.dailyNewItems.clamp(0, 1), 1, 'q3', scale),
              SizedBox(height: 16 * scale),
              Row(
                children: [
                  Expanded(
                    child: _sectionTitle(
                      s.badgesHeader(widget.store.allBadges.where((b) => b.unlocked).length, widget.store.allBadges.length),
                      scale,
                    ),
                  ),
                  if (widget.store.unclaimedBadgeCount > 0)
                    FilledButton.tonal(
                      style: FilledButton.styleFrom(
                        backgroundColor: GameColors.yellow,
                        foregroundColor: GameColors.ink,
                        padding: EdgeInsets.symmetric(
                            horizontal: 10 * scale, vertical: 4 * scale),
                      ),
                      onPressed: _claimAll,
                      child: Text(
                        s.claimAll(widget.store.unclaimedBadgeCount),
                        style: TextStyle(
                            fontSize: 12 * scale, fontWeight: FontWeight.w800),
                      ),
                    ),
                ],
              ),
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
              s.streakDaysLine(widget.store.streakDays),
              style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18 * scale,
                  fontWeight: FontWeight.w800,
                  color: GameColors.paper),
            ),
          ),
          Row(children: [
            CoinIcon(size: 22 * scale),
            SizedBox(width: 5 * scale),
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

  Widget _statsGrid(double scale) {
    final accPct = (widget.store.accuracy * 100).round();
    final items = <(String, String)>[
      (s.statAccuracy, '$accPct%'),
      (s.statBestCombo, 'x${widget.store.bestStreakAllTime}'),
      (s.statVip, '${widget.store.totalVipServed}'),
      (s.statToReview, '${widget.store.wrongPuzzleCount}'),
    ];
    return Wrap(
      spacing: 8 * scale,
      runSpacing: 8 * scale,
      children: [
        for (final it in items)
          Container(
            width: 158 * scale,
            padding: EdgeInsets.symmetric(
                horizontal: 10 * scale, vertical: 8 * scale),
            decoration: BoxDecoration(
              color: GameColors.paper,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: GameColors.wood, width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  it.$1,
                  style: TextStyle(
                      fontSize: 12 * scale,
                      color: GameColors.dim,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 2 * scale),
                Text(
                  it.$2,
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 18 * scale,
                    fontWeight: FontWeight.w900,
                    color: GameColors.primary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _badges(double scale) {
    final badges = widget.store.allBadges;
    return Wrap(
      spacing: 10 * scale,
      runSpacing: 10 * scale,
      children: [
        for (final b in badges) _badgeTile(b, scale),
      ],
    );
  }

  Widget _badgeTile(BadgeInfo b, double scale) {
    final claimable = b.unlocked && !b.claimed;
    return GestureDetector(
      onTap: () => claimable ? _claimOne(b) : _showBadgeInfo(b),
      child: Container(
        width: 106 * scale,
        padding:
            EdgeInsets.symmetric(vertical: 10 * scale, horizontal: 6 * scale),
        decoration: BoxDecoration(
          color: claimable
              ? const Color(0xFFFFF6D6)
              : (b.unlocked ? GameColors.paper : GameColors.cream),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: claimable
                ? GameColors.yellow
                : (b.unlocked ? GameColors.brick : GameColors.dim),
            width: claimable ? 2.5 : 2,
          ),
        ),
        child: Column(
          children: [
            Opacity(
              opacity: b.unlocked ? 1 : 0.35,
              child: Text(b.emoji, style: TextStyle(fontSize: 26 * scale)),
            ),
            SizedBox(height: 4 * scale),
            Text(
              b.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12 * scale,
                fontWeight: FontWeight.w700,
                color: b.unlocked ? GameColors.ink : GameColors.dim,
              ),
            ),
            SizedBox(height: 4 * scale),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 6 * scale, vertical: 2 * scale),
              decoration: BoxDecoration(
                color: claimable
                    ? GameColors.yellow
                    : (b.claimed
                        ? GameColors.greenSoft
                        : GameColors.paper.withValues(alpha: 0.7)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    claimable
                        ? s.claimPlus(b.rewardCoins)
                        : (b.claimed ? s.claimedLabel : '+${b.rewardCoins}'),
                    style: TextStyle(
                      fontSize: 10 * scale,
                      fontWeight: FontWeight.w800,
                      color: claimable
                          ? GameColors.ink
                          : (b.claimed ? GameColors.green : GameColors.dim),
                    ),
                  ),
                  if (!b.claimed) ...[
                    SizedBox(width: 3 * scale),
                    CoinIcon(size: 12 * scale),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _claimOne(BadgeInfo b) async {
    final earned = await widget.store.claimBadge(b.id);
    if (!mounted || earned <= 0) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(s.claimedBadge(earned, b.label)),
      duration: const Duration(seconds: 2),
    ));
  }

  Future<void> _claimAll() async {
    final earned = await widget.store.claimAllBadges();
    if (!mounted || earned <= 0) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(s.claimedAllTotal(earned)),
      duration: const Duration(seconds: 2),
    ));
  }

  void _showBadgeInfo(BadgeInfo b) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('${b.emoji} ${b.label}: ${b.requirement} (+${b.rewardCoins} xu)'),
      duration: const Duration(seconds: 2),
    ));
  }
}
