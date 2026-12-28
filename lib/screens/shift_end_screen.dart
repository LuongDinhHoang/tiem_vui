import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/item.dart';
import '../models/round_result.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../services/review_service.dart';
import '../services/share_service.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/confetti_painter.dart';
import '../widgets/anim/coin_reward.dart';
import '../widgets/anim/unlock_stamp.dart';
import '../widgets/item_icon.dart';
import '../widgets/retro/gach_bong_background.dart';
import 'game_screen.dart';
import '../l10n/strings.dart';

class ShiftEndScreen extends StatefulWidget {
  final GameData data;
  final ProgressStore store;
  final int score;
  final int correctCount;
  final List<RoundResult> results;
  final List<Item> newItems;
  final bool record;
  final int coinsEarned;
  final List<String> quests;
  final bool unlockedNewTier;

  const ShiftEndScreen({
    super.key,
    required this.data,
    required this.store,
    required this.score,
    required this.correctCount,
    required this.results,
    required this.newItems,
    required this.record,
    this.coinsEarned = 0,
    this.quests = const [],
    this.unlockedNewTier = false,
  });

  @override
  State<ShiftEndScreen> createState() => _ShiftEndScreenState();
}

class _ShiftEndScreenState extends State<ShiftEndScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _confetti;
  bool _celebrate = false;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _confetti =
        AnimationController(vsync: this, duration: const Duration(seconds: 5));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _celebrate = widget.record || widget.newItems.isNotEmpty;
    if (_celebrate && !MediaQuery.of(context).disableAnimations) {
      _confetti.forward();
    }
    if (_stars >= 3 || widget.unlockedNewTier) {
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (!mounted) return;
        ReviewService.maybeRequestReview(
          store: widget.store,
          achievedThreeStars: _stars >= 3,
          unlockedNewTier: widget.unlockedNewTier,
        );
      });
    }
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  int get _stars {
    final c = widget.correctCount;
    if (c >= 5) return 3;
    if (c == 4) return 2;
    if (c == 3) return 1;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final wrongRounds = widget.results.where((r) => !r.correct).toList();
    return Scaffold(
      body: GachBongBackground(
        child: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  const SceneBanner(kind: SceneKind.closing),
                  const SizedBox(height: 12),
                  Text(
                    'Kết ca!',
                    style: const TextStyle(
                        fontFamily: 'serif',
                        fontSize: 32,
                        fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  _buildStars(),
                  const SizedBox(height: 8),
                  Text(
                    s.servedCorrectRe(widget.correctCount, widget.results.length),
                    style: const TextStyle(
                        fontSize: 19, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Column(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _chip(s.shiftScore(widget.score)),
                          if (widget.record) ...[
                            const SizedBox(width: 8),
                            _chip('🏆 Kỷ lục mới!'),
                          ],
                        ],
                      ),
                      if (widget.coinsEarned > 0) ...[
                        const SizedBox(height: 8),
                        _coinChip(widget.coinsEarned),
                      ],
                    ],
                  ),
                  if (widget.quests.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      s.questsInline(widget.quests.join(' · ')),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: GameColors.brick),
                    ),
                  ],
                  if (widget.newItems.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(s.newItemsBadge,
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    UnlockStamp(label: 'Mở khoá'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final item in widget.newItems)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: GameColors.pastelFor(item.id),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: GameColors.wood),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ItemIcon(item: item, size: 22),
                                const SizedBox(width: 6),
                                Text(item.name,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: GameColors.primary,
                      minimumSize: const Size(220, 56),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22)),
                    ),
                    onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (_) => GameScreen(
                                data: widget.data,
                                store: widget.store))),
                    child: Text(s.playNewShift,
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w800)),
                  ),
                  TextButton(
                    onPressed: () => ShareService.shareResult(
                      context: context,
                      headline: 'Kết ca',
                      score: widget.score,
                      correct: widget.correctCount,
                      unlockedItems: widget.store.unlockedItemCount,
                      totalItems: widget.data.items.length,
                    ),
                    child: Text(s.shareResult),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(s.home),
                  ),
                  if (wrongRounds.isNotEmpty) _buildReview(wrongRounds),
                ],
              ),
            ),
          ),
          if (_celebrate)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 220,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _confetti,
                  builder: (context, _) => CustomPaint(
                    painter: ConfettiPainter(_confetti.value),
                    size: Size.infinite,
                  ),
                ),
              ),
            ),
        ],
        ),
      ),
    );
  }

  Widget _buildStars() {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final animate = _celebrate && !reduceMotion;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 3; i++) _star(i, animate),
      ],
    );
  }

  Widget _star(int i, bool animate) {
    final filled = i < _stars;
    if (!animate) {
      return Opacity(
        opacity: filled ? 1 : 0.22,
        child: const Text('⭐', style: TextStyle(fontSize: 30)),
      );
    }
    final start = (0.05 + i * 0.14).clamp(0.0, 1.0);
    final end = (start + 0.22).clamp(0.0, 1.0);
    final anim = CurvedAnimation(
      parent: _confetti,
      curve: Interval(start, end, curve: Curves.elasticOut),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (context, _) {
        final value = anim.value;
        return Opacity(
          opacity: filled ? value.clamp(0.0, 1.0) : 0.22,
          child: Transform.scale(
            scale: filled ? value.clamp(0.0, 1.2) : 1,
            child: const Text('⭐', style: TextStyle(fontSize: 30)),
          ),
        );
      },
    );
  }

  Widget _chip(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: GameColors.wood),
        ),
        child: Text(text,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w700)),
      );

  Widget _coinChip(int coins) => CoinRewardChip(amount: coins);

  Widget _buildReview(List<RoundResult> wrongRounds) {
    return ExpansionTile(
      title: Text(s.reviewWrongCount(wrongRounds.length),
          style: const TextStyle(fontWeight: FontWeight.w700)),
      children: [
        for (final r in wrongRounds)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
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
