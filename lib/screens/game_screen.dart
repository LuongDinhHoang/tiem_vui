import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game_theme.dart';
import '../models/game_mode.dart';
import '../models/item.dart';
import '../models/puzzle.dart';
import '../models/round_result.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../services/puzzle_selector.dart';
import '../services/sound_service.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/feedback_panel.dart';
import '../widgets/item_card.dart';
import '../widgets/item_image_dialog.dart';
import '../widgets/speech_bubble.dart';
import '../widgets/timer_bar.dart';
import 'mode_end_screen.dart';
import 'shift_end_screen.dart';
import 'tutorial_done_screen.dart';

enum RoundPhase { asking, answered }

class GameScreen extends StatefulWidget {
  final GameData data;
  final ProgressStore store;
  final bool tutorial;
  final GameMode mode;

  const GameScreen({
    super.key,
    required this.data,
    required this.store,
    this.tutorial = false,
    this.mode = GameMode.shift,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with WidgetsBindingObserver {
  static const _shiftSeconds = 30;
  static const _endlessSeconds = 20;
  static const _blitzTotal = 60;

  late List<Puzzle> _puzzles;
  int _index = 0;
  int _score = 0;
  int _correctCount = 0;
  final List<RoundResult> _results = [];
  final ScrollController _shelfScrollController = ScrollController();
  List<String> _displayChoices = [];
  RoundPhase _phase = RoundPhase.asking;
  String? _chosenId;
  int _secondsLeft = _shiftSeconds;
  int _blitzLeft = _blitzTotal;
  int _lives = 3;
  Timer? _timer;
  int _streak = 0;
  String _bantLine = '';
  double _scale = 1;
  bool _hintUsed = false;

  bool get _tutorial => widget.tutorial;
  GameMode get _mode => widget.mode;
  Puzzle get _puzzle => _puzzles[_index];
  bool get _lastRound => _index >= _puzzles.length - 1;

  int get _roundSeconds => switch (_mode) {
        GameMode.shift => _shiftSeconds + widget.store.timeBonus,
        GameMode.endless => _endlessSeconds + widget.store.timeBonus,
        GameMode.blitz => 0,
      };

  int get _roundTotal => switch (_mode) {
        GameMode.shift => _shiftSeconds + widget.store.timeBonus,
        GameMode.endless => _endlessSeconds + widget.store.timeBonus,
        GameMode.blitz => _blitzTotal,
      };

  @override
  void initState() {
    super.initState();
    debugPrint(
        '[PAGE] init: GameScreen (mode: ${_mode.name}, tutorial: $_tutorial)');
    WidgetsBinding.instance.addObserver(this);
    if (_tutorial) {
      _puzzles = [
        PuzzleSelector.selectTutorial(
          widget.data.puzzles,
          widget.store.recentPuzzleIds,
          random: Random(7),
        )
      ];
    } else if (_mode == GameMode.shift) {
      _puzzles = _selectShiftPuzzles();
    } else {
      _puzzles = _poolPuzzles();
    }
    _startRound();
  }

  /// Bốc một loạt câu ngẫu nhiên cho chơi nhanh / vô tận.
  List<Puzzle> _poolPuzzles() {
    final pool = List<Puzzle>.of(widget.data.puzzles)..shuffle(Random());
    final tier = widget.store.unlockedTier;
    final allowed = pool
        .where((p) => widget.data.itemById(p.correctItemId).tier <= tier)
        .toList();
    final usable = allowed.length >= 8 ? allowed : pool;
    return usable.take(40).toList();
  }

  List<Puzzle> _selectShiftPuzzles() {
    final tier = widget.store.unlockedTier;
    final snapshot = widget.data.items
        .where((i) => i.tier <= tier)
        .map((i) => i.id)
        .toSet();
    final picked = PuzzleSelector.selectShift(
      allPuzzles: widget.data.puzzles,
      unlockedItemIds: snapshot,
      recentIds: widget.store.recentPuzzleIds,
      firstShiftEver: widget.store.shiftsPlayed == 0,
      unlockShift: tier > widget.store.maxTierPlayed,
      newTierItemIds: widget.data.items
          .where((i) => i.tier == tier)
          .map((i) => i.id)
          .toSet(),
    );
    widget.store.pushRecentPuzzleIds(picked.map((p) => p.id).toList());
    return picked;
  }

  void _startRound() {
    _displayChoices = List.of(_puzzle.choices)..shuffle();
    _secondsLeft = _roundSeconds;
    _phase = RoundPhase.asking;
    _chosenId = null;
    _hintUsed = false;
    _bantLine = widget.data.banter.pick(widget.data.banter.intro);
    _timer?.cancel();
    if (!_tutorial) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }
    setState(() {});
  }

  void _tick() {
    if (_phase != RoundPhase.asking) return;
    if (_mode == GameMode.blitz) {
      var over = false;
      setState(() {
        _blitzLeft--;
        if (_blitzLeft <= 0) {
          _timer?.cancel();
          over = true;
        }
      });
      if (over) _finishMode();
      return;
    }
    var timedOut = false;
    setState(() {
      _secondsLeft--;
      if (_secondsLeft == 10) {
        _bantLine = widget.data.banter.pick(widget.data.banter.hurry);
      }
      if (_secondsLeft <= 0) {
        _timer?.cancel();
        _phase = RoundPhase.answered;
        _streak = 0;
        if (_mode == GameMode.endless) _lives--;
        _results.add(RoundResult(
            puzzle: _puzzle, chosenItemId: null, correct: false, points: 0));
        timedOut = true;
      }
    });
    if (timedOut) {
      _notifyFeedback(false);
      _showResultDialog();
    }
  }

  void _onTapItem(String id) {
    if (_phase != RoundPhase.asking) return;
    _timer?.cancel();
    final correct = id == _puzzle.correctItemId;
    final points = correct && !_tutorial ? _pointsFor(correct) : 0;
    setState(() {
      _chosenId = id;
      _phase = RoundPhase.answered;
      _score += points;
      if (correct) {
        _correctCount++;
      } else {
        _streak = 0;
        if (_mode == GameMode.endless) _lives--;
      }
      _results.add(RoundResult(
          puzzle: _puzzle, chosenItemId: id, correct: correct, points: points));
    });
    _notifyFeedback(correct);
    _showResultDialog();
  }

  Future<void> _buyHint() async {
    if (_phase != RoundPhase.asking) return;
    final ok = await widget.store.spendCoins(50);
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Không đủ xu để mua gợi ý!'),
        duration: Duration(seconds: 1),
      ));
      return;
    }
    setState(() => _hintUsed = true);
  }

  int _pointsFor(bool correct) {
    _streak++;
    var extra = _streak - 1;
    if (extra > 4) extra = 4;
    return 100 + 5 * _secondsLeft + 20 * extra;
  }

  void _notifyFeedback(bool correct) {
    if (!widget.store.soundEnabled) return;
    HapticFeedback.lightImpact();
    SoundService.play(correct ? SoundEffect.correct : SoundEffect.wrong);
  }

  Future<void> _next() async {
    if (_tutorial) {
      await _finish();
      return;
    }
    if (_mode == GameMode.shift) {
      if (_index < _puzzles.length - 1) {
        setState(() => _index++);
        _startRound();
      } else {
        await _finish();
      }
      return;
    }
    // Chơi nhanh / vô tận
    if (_mode == GameMode.endless && _lives <= 0) {
      await _finishMode();
      return;
    }
    if (_mode == GameMode.blitz && _blitzLeft <= 0) {
      await _finishMode();
      return;
    }
    if (_index >= _puzzles.length - 1) {
      _puzzles = [..._puzzles, ..._poolPuzzles()];
    }
    setState(() => _index++);
    _startRound();
  }

  Future<void> _finish() async {
    if (widget.store.soundEnabled) {
      SoundService.play(SoundEffect.open);
    }
    if (_tutorial) {
      await widget.store.setTutorialDone(true);
      if (!mounted) return;
      _pushReplacement(TutorialDoneScreen(
          data: widget.data, store: widget.store));
      return;
    }
    final before = widget.store.totalCorrect;
    await widget.store.addCorrect(_correctCount);
    await widget.store.setShiftsPlayed(widget.store.shiftsPlayed + 1);
    await widget.store.setMaxTierPlayed(widget.store.unlockedTier);
    final record = _score > widget.store.highScore;
    if (record) await widget.store.setHighScore(_score);
    final after = widget.store.totalCorrect;
    final newItems = widget.data.items
        .where((i) => i.unlockAt > before && i.unlockAt <= after)
        .toList();
    final reward = await widget.store.registerSession(
      correct: _correctCount,
      newItems: newItems.length,
      score: _score,
      mode: GameMode.shift,
    );
    if (!mounted) return;
    _pushReplacement(ShiftEndScreen(
      data: widget.data,
      store: widget.store,
      score: _score,
      correctCount: _correctCount,
      results: List.of(_results),
      newItems: newItems,
      record: record,
      coinsEarned: reward.coinsEarned,
      quests: reward.completedQuests,
    ));
  }

  Future<void> _finishMode() async {
    _timer?.cancel();
    if (widget.store.soundEnabled) SoundService.play(SoundEffect.open);
    final record = _score >
        (_mode == GameMode.blitz
            ? widget.store.highScoreBlitz
            : widget.store.highScoreEndless);
    final reward = await widget.store.registerSession(
      correct: _correctCount,
      newItems: 0,
      score: _score,
      mode: _mode,
    );
    if (!mounted) return;
    final best = _mode == GameMode.blitz
        ? widget.store.highScoreBlitz
        : widget.store.highScoreEndless;
    _pushReplacement(ModeEndScreen(
      mode: _mode,
      data: widget.data,
      store: widget.store,
      score: _score,
      correctCount: _correctCount,
      best: best,
      record: record,
      coinsEarned: reward.coinsEarned,
      quests: reward.completedQuests,
    ));
  }

  void _pushReplacement(Widget screen) {
    Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => screen));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _shelfScrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_tutorial) return;
    if (state == AppLifecycleState.paused && _phase == RoundPhase.asking) {
      _timer?.cancel();
    } else if (state == AppLifecycleState.resumed &&
        _phase == RoundPhase.asking) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
          final narrow = constraints.maxWidth < 380 || textScale > 1.3;
          final scale = uiScaleFor(constraints.biggest);
          _scale = scale;
          return Column(
            children: [
              const SceneBanner(kind: SceneKind.awningStrip),
              _buildTopBar(),
              if (!_tutorial)
                TimerBar(
                  secondsLeft: _mode == GameMode.blitz ? _blitzLeft : _secondsLeft,
                  totalSeconds: _roundTotal,
                ),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: min(280 * scale, constraints.maxHeight * 0.34),
                ),
                child: _buildBubble(scale),
              ),
              Expanded(child: _buildShelf(narrow, scale)),
            ],
          );
        }),
      ),
    );
  }

  String get _customerChip {
    if (_tutorial) return 'Lượt tập';
    return switch (_mode) {
      GameMode.shift => 'Khách ${_index + 1}/${_puzzles.length}',
      GameMode.blitz => 'Đúng: $_correctCount',
      GameMode.endless => '❤️ x$_lives',
    };
  }

  Widget _buildTopBar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 8, 2),
          child: Row(
            children: [
              Flexible(
                  child: _fitChip(_chip(_customerChip))),
              const SizedBox(width: 8),
              Flexible(
                  child: _fitChip(
                      _chip(_tutorial ? 'Không tính giờ' : 'Điểm: $_score'))),
              if (!_tutorial && _streak >= 2) ...[
                const SizedBox(width: 8),
                Flexible(child: _fitChip(_chip('🔥 x$_streak'))),
              ],
              if (!_tutorial) ...[
                const SizedBox(width: 8),
                Flexible(
                    child: _fitChip(_chip('🪙 ${widget.store.coins}'))),
              ],
              const Spacer(),
              if (!_tutorial)
                IconButton(
                  tooltip: 'Mua gợi ý (50 xu)',
                  onPressed:
                      _phase == RoundPhase.asking && !_hintUsed ? _buyHint : null,
                  icon: Icon(
                    _hintUsed ? Icons.lightbulb : Icons.lightbulb_outline,
                    color: _hintUsed ? GameColors.yellow : null,
                  ),
                ),
              IconButton(
                tooltip: 'Bật/tắt âm thanh và rung',
                onPressed: () async {
                  final enabled = !widget.store.soundEnabled;
                  await widget.store.setSoundEnabled(enabled);
                  await SoundService.applySoundEnabled(enabled);
                  setState(() {});
                },
                icon: Icon(widget.store.soundEnabled
                    ? Icons.volume_up
                    : Icons.volume_off),
              ),
            ],
          ),
        ),
        if (_phase == RoundPhase.answered &&
            _results.isNotEmpty &&
            _results.last.correct &&
            !_tutorial)
          _scorePopup(),
      ],
    );
  }

  Widget _scorePopup() {
    if (MediaQuery.of(context).disableAnimations) {
      return const SizedBox.shrink();
    }
    return Positioned(
      top: -4,
      right: 60,
      child: TweenAnimationBuilder<double>(
        key: ValueKey('popup_$_index'),
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 800),
        builder: (context, t, _) => Opacity(
          opacity: 1 - t,
          child: Transform.translate(
            offset: Offset(0, -34 * t),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: GameColors.greenSoft,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: GameColors.green),
              ),
              child: Text(
                '+${_results.last.points}',
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: GameColors.green),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fitChip(Widget chip) =>
      FittedBox(fit: BoxFit.scaleDown, child: chip);

  Widget _chip(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: GameColors.paper,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: GameColors.woodDark),
        ),
        child: Text(text,
            style: const TextStyle(
                fontFamily: 'serif',
                fontSize: 15,
                fontWeight: FontWeight.w700)),
      );

  Widget _buildBubble(double scale) {
    final bubble = SpeechBubble(
      customerName: _puzzle.customerName,
      customerEmoji: _puzzle.customerEmoji,
      dialogue: _puzzle.dialogue,
      note: _bantLine,
      scale: scale,
    );
    if (MediaQuery.of(context).disableAnimations) return bubble;
    return TweenAnimationBuilder<double>(
      key: ValueKey('${_puzzle.id}_$_index'),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 220),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 14 * (1 - t)),
          child: child,
        ),
      ),
      child: bubble,
    );
  }

  Widget _buildShelf(bool narrow, double scale) {
    final cols = narrow ? 2 : 3;
    // Chữ hệ thống to → thẻ cao hơn tương ứng để tên món không tràn.
    final ts =
        (MediaQuery.textScalerOf(context).scale(14) / 14).clamp(1.0, 1.6);
    // Trên màn rộng (tablet) giới hạn bề ngang kệ để thẻ không phóng quá to.
    final shelf = Container(
      margin: const EdgeInsets.fromLTRB(12, 2, 12, 8),
      decoration: BoxDecoration(
        color: GameColors.wood,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: GameColors.woodDark, width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: LayoutBuilder(
          builder: (context, c) {
            final compact =
                cols == 2 ? c.maxHeight < 420 : c.maxHeight < 290;
            final baseRatio = cols == 3
                ? (compact ? 1.08 : 0.92)
                : (compact ? 1.25 : 1.05);
            final grid = GridView.count(
              crossAxisCount: cols,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: baseRatio / ts,
              children: [for (final id in _displayChoices) _cardFor(id, scale)],
            );
            return RawScrollbar(
              controller: _shelfScrollController,
              thumbVisibility: true,
              trackVisibility: false,
              thickness: 5,
              radius: const Radius.circular(99),
              thumbColor: Colors.white.withValues(alpha: 0.92),
              mainAxisMargin: 14,
              crossAxisMargin: 2.5,
              child: ScrollConfiguration(
                behavior:
                    ScrollConfiguration.of(context).copyWith(scrollbars: false),
                child: SingleChildScrollView(
                  controller: _shelfScrollController,
                  padding: const EdgeInsets.all(10),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                        minHeight: max(0, c.maxHeight - 20)),
                    child: Center(child: grid),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: shelf,
      ),
    );
  }

  Widget _cardFor(String id, double scale) {
    final item = widget.data.itemById(id);
    CardMark mark = CardMark.none;
    if (_phase == RoundPhase.answered) {
      if (id == _puzzle.correctItemId) {
        mark = CardMark.correct;
      } else if (id == _chosenId) {
        mark = CardMark.chosenWrong;
      } else {
        mark = CardMark.dimmed;
      }
    }
    return ItemCard(
      item: item,
      mark: mark,
      hinted: _hintUsed &&
          _phase == RoundPhase.asking &&
          id == _puzzle.correctItemId,
      onInfo: () => _showItemImageDialog(item),
      onTap: _phase == RoundPhase.asking ? () => _onTapItem(id) : null,
    );
  }

  Future<void> _showItemImageDialog(Item item) {
    return showDialog(
      context: context,
      builder: (_) => ItemImageDialog(item: item),
    );
  }

  Future<void> _showResultDialog() async {
    final result = _results.last;
    final correctItem = widget.data.itemById(_puzzle.correctItemId);
    final banter = widget.data.banter;
    final String title;
    final String reason;
    final String reaction;
    if (result.correct) {
      title = '✅ Chuẩn luôn!';
      reason = _puzzle.explanation;
      reaction = banter.pick(banter.correct);
    } else if (result.timedOut) {
      title = '⏰ Hết giờ rồi!';
      reason = 'Đáp án là ${correctItem.name}. ${_puzzle.explanation}';
      reaction = banter.pick(banter.timeout);
    } else {
      final chosen = widget.data.itemById(result.chosenItemId!);
      title = '❌ Chưa đúng rồi!';
      reason =
          '${chosen.name} chưa hợp: ${_puzzle.wrongExplanations[result.chosenItemId] ?? _puzzle.explanation}';
      reaction = banter.pick(banter.wrong);
    }
    final buttonLabel = _tutorial
        ? 'Xong lượt tập'
        : (_mode == GameMode.shift
            ? (_lastRound ? 'Kết thúc ca' : 'Khách tiếp theo →')
            : 'Tiếp tục →');
    final banner = result.correct ? SceneKind.correct : SceneKind.wrong;
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => FeedbackPanel(
        title: title,
        reason: reason,
        reaction: reaction,
        pointsLabel: result.correct && !_tutorial ? '+${result.points}' : null,
        buttonLabel: buttonLabel,
        bannerKind: banner,
        scale: _scale,
        onNext: () {
          Navigator.of(dialogContext).pop();
          _next();
        },
      ),
    );
  }
}
