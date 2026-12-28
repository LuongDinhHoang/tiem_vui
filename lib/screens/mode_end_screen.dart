import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/game_mode.dart';
import '../models/round_result.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../services/share_service.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/anim/coin_reward.dart';
import '../widgets/retro/gach_bong_background.dart';
import '../widgets/retro/retro_button.dart';
import 'game_screen.dart';
import '../l10n/strings.dart';

class ModeEndScreen extends StatefulWidget {
  final GameMode mode;
  final GameData data;
  final ProgressStore store;
  final int score;
  final int correctCount;
  final List<RoundResult> results;
  final int best;
  final bool record;
  final int coinsEarned;
  final List<String> quests;
  final List<String> pattern;

  const ModeEndScreen({
    super.key,
    required this.mode,
    required this.data,
    required this.store,
    required this.score,
    required this.correctCount,
    this.results = const [],
    required this.best,
    required this.record,
    this.coinsEarned = 0,
    this.quests = const [],
    this.pattern = const [],
  });

  @override
  State<ModeEndScreen> createState() => _ModeEndScreenState();
}

class _ModeEndScreenState extends State<ModeEndScreen> {

  String get _title => switch (widget.mode) {
        GameMode.blitz => s.endBlitz,
        GameMode.endless => s.endEndless,
        GameMode.review => s.endReviewDone,
        GameMode.daily => 'Thử thách ngày',
        GameMode.shift => s.endShift,
      };

  String get _todaySubtitle {
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')}/'
        '${now.month.toString().padLeft(2, '0')}/${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final wrongRounds = widget.results.where((r) => !r.correct).toList();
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
                  if (widget.pattern.isNotEmpty) ...[
                    SizedBox(height: 10 * scale),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16 * scale,
                        vertical: 10 * scale,
                      ),
                      decoration: BoxDecoration(
                        color: GameColors.paper,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: GameColors.wood, width: 1.5),
                      ),
                      child: Column(
                        children: [
                          Text(
                            ShareService.patternToEmoji(widget.pattern),
                            style: TextStyle(
                              fontSize: 28 * scale,
                              letterSpacing: 4,
                            ),
                          ),
                          if (widget.store.dailyChallengeStreak > 0) ...[
                            SizedBox(height: 4 * scale),
                            Text(
                              'Chuỗi thử thách: ${widget.store.dailyChallengeStreak} ngày',
                              style: TextStyle(
                                fontSize: 12 * scale,
                                fontWeight: FontWeight.w700,
                                color: GameColors.primary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                  if (widget.mode != GameMode.review) ...[
                    Text('${s.score}: ${widget.score}',
                        style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 34 * scale,
                            fontWeight: FontWeight.w900,
                            color: GameColors.primary)),
                    SizedBox(height: 6 * scale),
                  ],
                  Text(
                    switch (widget.mode) {
                      GameMode.endless =>
                        s.servedCorrect(widget.correctCount),
                      GameMode.review =>
                        s.reviewedCorrect(widget.correctCount, widget.results.length),
                      _ => s.answeredCorrect(widget.correctCount),
                    },
                    style: TextStyle(
                        fontSize: 17 * scale, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 4 * scale),
                  if (widget.mode == GameMode.review)
                    Text(
                      widget.store.wrongPuzzleCount == 0
                          ? s.reviewAllDone
                          : s.reviewRemaining(widget.store.wrongPuzzleCount),
                      style: TextStyle(
                          fontSize: 14 * scale, color: GameColors.dim),
                    )
                  else
                    Text('${s.best}: ${widget.best}',
                        style: TextStyle(
                            fontSize: 14 * scale, color: GameColors.dim)),
                  if (widget.record)
                    Text(s.newRecord,
                        style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 17 * scale,
                            fontWeight: FontWeight.w800,
                            color: GameColors.brick)),
                  SizedBox(height: 10 * scale),
                  if (widget.coinsEarned > 0) _coinsChip(scale),
                  if (widget.quests.isNotEmpty) _questsBox(scale),
                  SizedBox(height: 16 * scale),
                  if (widget.mode != GameMode.review ||
                      widget.store.wrongPuzzleCount > 0)
                    RetroButton(
                      label: widget.mode == GameMode.review
                          ? s.reviewContinue
                          : s.playAgain,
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
                    label: s.shareResult,
                    scale: scale,
                    width: 220,
                    fontSize: 16,
                    fill: GameColors.paper,
                    textColor: GameColors.primary,
                    onTap: () => ShareService.shareResult(
                      context: context,
                      headline: _title,
                      subtitle: widget.mode == GameMode.daily
                          ? _todaySubtitle
                          : null,
                      score: widget.score,
                      correct: widget.correctCount,
                      unlockedItems: widget.store.unlockedItemCount,
                      totalItems: widget.data.items.length,
                      showScore: widget.mode != GameMode.review,
                      pattern: widget.pattern,
                      streakDays: widget.mode == GameMode.daily
                          ? widget.store.dailyChallengeStreak
                          : widget.store.streakDays,
                    ),
                  ),
                  SizedBox(height: 10 * scale),
                  RetroButton(
                    label: s.home,
                    scale: scale,
                    width: 160,
                    fontSize: 16,
                    fill: GameColors.paper,
                    textColor: GameColors.primary,
                    onTap: () => Navigator.of(context)
                        .popUntil((route) => route.isFirst),
                  ),
                  if (wrongRounds.isNotEmpty) ...[
                    SizedBox(height: 12 * scale),
                    _buildReview(wrongRounds),
                  ],
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _coinsChip(double scale) =>
      CoinRewardChip(amount: widget.coinsEarned, scale: scale);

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
          Text(s.questsHeader,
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

  Widget _buildReview(List<RoundResult> wrongRounds) {
    return ExpansionTile(
      title: Text(s.reviewWrongCount(wrongRounds.length),
          style: const TextStyle(fontWeight: FontWeight.w700)),
      children: [
        for (final r in wrongRounds)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(4, 0, 4, 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: GameColors.wood),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${r.puzzle.customerEmoji} ${r.puzzle.customerName}',
                    style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('“${r.puzzle.dialogue}”',
                    style: const TextStyle(
                        fontStyle: FontStyle.italic, fontSize: 14)),
                const SizedBox(height: 6),
                Text(
                  r.timedOut
                      ? 'Hết giờ — đáp án là ${widget.data.itemById(r.puzzle.correctItemId).name}'
                      : 'Bạn chọn: ${widget.data.itemById(r.chosenItemId!).name} — đáp án là ${widget.data.itemById(r.puzzle.correctItemId).name}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  r.timedOut
                      ? r.puzzle.explanation
                      : r.puzzle.wrongExplanations[r.chosenItemId] ??
                          r.puzzle.explanation,
                  style: const TextStyle(fontSize: 14, height: 1.3),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
