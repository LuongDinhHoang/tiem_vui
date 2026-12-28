import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game_theme.dart';
import '../models/game_mode.dart';
import '../models/item.dart';
import '../models/puzzle.dart';
import '../models/round_result.dart';
import '../services/analytics_service.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../services/puzzle_selector.dart';
import '../services/sound_service.dart';
import '../widgets/audio_settings_dialog.dart';
import '../widgets/anim/fly_to_target.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/coin_icon.dart';
import '../widgets/feedback_panel.dart';
import '../widgets/item_card.dart';
import '../widgets/item_icon.dart';
import '../widgets/item_image_dialog.dart';
import '../widgets/speech_bubble.dart';
import '../widgets/timer_bar.dart';
import 'mode_end_screen.dart';
import 'shift_end_screen.dart';
import 'tutorial_done_screen.dart';
import '../l10n/strings.dart';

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
  final List<String> _dailyPattern = [];
  final ScrollController _shelfScrollController = ScrollController();
  List<String> _displayChoices = [];
  final Map<String, GlobalKey> _cardKeys = {};
  final GlobalKey _basketKey = GlobalKey();
  RoundPhase _phase = RoundPhase.asking;
  String? _chosenId;
  int _secondsLeft = _shiftSeconds;
  int _blitzLeft = _blitzTotal;
  int _lives = 3;
  Timer? _timer;
  int _streak = 0;
  int _bestStreak = 0;
  int _vipServed = 0;
  int? _vipShiftIndex;
  String _bantLine = '';
  double _scale = 1;
  bool _hintUsed = false;
  bool _pausedByDialog = false;
  bool _allowPop = false;
  Future<void>? _pendingOutcome;

  bool get _tutorial => widget.tutorial;
  GameMode get _mode => widget.mode;
  bool get _noTimer => _tutorial || _mode == GameMode.review;
  Puzzle get _puzzle => _puzzles[_index];
  bool get _lastRound => _index >= _puzzles.length - 1;

  bool get _isVipRound {
    if (_tutorial || _mode == GameMode.blitz || _mode == GameMode.review) {
      return false;
    }
    if (_mode == GameMode.shift) {
      return _vipShiftIndex != null && _index == _vipShiftIndex;
    }
    // Vô tận: cứ khách thứ 5, 10, 15... là Khách VIP.
    return _mode == GameMode.endless && _index > 0 && (_index + 1) % 5 == 0;
  }

  int get _roundSeconds {
    final base = switch (_mode) {
      GameMode.shift => _shiftSeconds + widget.store.timeBonus,
      GameMode.daily => _shiftSeconds + widget.store.timeBonus,
      GameMode.endless => _endlessSeconds + widget.store.timeBonus,
      GameMode.blitz => 0,
      GameMode.review => 0,
    };
    if (base == 0) return 0;
    var seconds = _isVipRound ? max(12, base - 6) : base;
    // Độ khó thật: câu càng khó, thời gian càng ít.
    final penalty = switch (_puzzle.difficulty) {
      'hard' => 8,
      'medium' => 4,
      _ => 0,
    };
    return max(10, seconds - penalty);
  }

  int get _roundTotal => switch (_mode) {
        GameMode.shift => _roundSeconds,
        GameMode.daily => _roundSeconds,
        GameMode.endless => _roundSeconds,
        GameMode.blitz => _blitzTotal,
        GameMode.review => 0,
      };

  @override
  void initState() {
    super.initState();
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
      if (_puzzles.length >= 4) {
        // Chọn 1 khách VIP ngẫu nhiên ở lượt 4 hoặc 5 để tạo cao trào.
        _vipShiftIndex = 3 + Random().nextInt(_puzzles.length - 3);
      }
    } else if (_mode == GameMode.review) {
      _puzzles = _selectReviewPuzzles();
    } else if (_mode == GameMode.daily) {
      _puzzles = PuzzleSelector.selectDaily(allPuzzles: widget.data.puzzles);
    } else {
      _puzzles = _poolPuzzles();
    }
    AnalyticsService.logShiftStart(
      mode: _mode,
      tier: widget.store.unlockedTier,
      isTutorial: _tutorial,
    );
    _startRound();
  }

  /// Bốc tối đa 5 câu người chơi hay trả lời sai nhất để ôn tập.
  List<Puzzle> _selectReviewPuzzles() {
    final byId = {for (final p in widget.data.puzzles) p.id: p};
    final wrongIds = widget.store.topWrongPuzzleIds;
    final picked = <Puzzle>[
      for (final id in wrongIds)
        if (byId.containsKey(id)) byId[id]!,
    ];
    if (picked.isNotEmpty) return picked.take(5).toList();
    return _poolPuzzles().take(5).toList();
  }

  /// Bốc một loạt câu ngẫu nhiên cho chơi nhanh / vô tận,
  /// chỉ dùng các câu mà toàn bộ 6 lựa chọn đều đã mở khóa.
  List<Puzzle> _poolPuzzles() {
    final tier = widget.store.unlockedTier;
    final unlockedIds = widget.data.items
        .where((i) => i.tier <= tier)
        .map((i) => i.id)
        .toSet();
    final recent = widget.store.recentPuzzleIds.toSet();
    final eligible = widget.data.puzzles
        .where((p) => unlockedIds.containsAll(p.choices))
        .toList();
    final base = eligible.isNotEmpty ? eligible : List<Puzzle>.of(widget.data.puzzles);
    final fresh = base.where((p) => !recent.contains(p.id)).toList()
      ..shuffle(Random());
    final old = base.where((p) => recent.contains(p.id)).toList()
      ..shuffle(Random());
    final picked = [...fresh, ...old].take(40).toList();
    widget.store.pushRecentPuzzleIds(picked.take(10).map((p) => p.id).toList());
    return picked;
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
    if (!_noTimer) {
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
        if (_mode == GameMode.daily) _dailyPattern.add('r');
        timedOut = true;
      }
    });
    if (timedOut) {
      _pendingOutcome =
          widget.store.recordPuzzleOutcome(_puzzle.id, correct: false);
      _notifyFeedback(false);
      _showResultDialog();
    }
  }

  Future<void> _onTapItem(String id) async {
    if (_phase != RoundPhase.asking) return;
    _timer?.cancel();
    final correct = id == _puzzle.correctItemId;
    final vip = _isVipRound;
    final rawPoints =
        correct && !_tutorial && _mode != GameMode.review ? _pointsFor(correct) : 0;
    final points = vip ? rawPoints * 2 : rawPoints;
    setState(() {
      _chosenId = id;
      _phase = RoundPhase.answered;
      _score += points;
      if (correct) {
        _correctCount++;
        if (vip) _vipServed++;
      } else {
        _streak = 0;
        if (_mode == GameMode.endless) _lives--;
      }
      _results.add(RoundResult(
          puzzle: _puzzle, chosenItemId: id, correct: correct, points: points));
      if (_mode == GameMode.daily) {
        _dailyPattern.add(correct ? (_hintUsed ? 'y' : 'g') : 'r');
      }
    });
    if (!_tutorial) {
      _pendingOutcome =
          widget.store.recordPuzzleOutcome(_puzzle.id, correct: correct);
    }
    _notifyFeedback(correct);
    if (correct && !_tutorial) {
      await _flyCorrectToBasket(id);
      if (!mounted) return;
    }
    _showResultDialog();
  }

  /// Món đúng bay từ thẻ vừa chọn lên "giỏ" của khách (khung hội thoại).
  Future<void> _flyCorrectToBasket(String id) async {
    if (MediaQuery.of(context).disableAnimations) return;
    final startBox =
        _cardKeys[id]?.currentContext?.findRenderObject() as RenderBox?;
    final endBox = _basketKey.currentContext?.findRenderObject() as RenderBox?;
    if (startBox == null ||
        endBox == null ||
        !startBox.attached ||
        !endBox.attached) {
      return;
    }
    final start = startBox.localToGlobal(startBox.size.center(Offset.zero));
    final end = endBox.localToGlobal(
        Offset(endBox.size.width / 2, endBox.size.height * 0.85));
    final overlay = Overlay.of(context);
    final completer = Completer<void>();
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => IgnorePointer(
        child: Stack(
          children: [
            FlyToTarget(
              start: start,
              end: end,
              child: ItemIcon(item: widget.data.itemById(id), size: 42),
              onDone: () {
                if (entry.mounted) entry.remove();
                if (!completer.isCompleted) completer.complete();
              },
            ),
          ],
        ),
      ),
    );
    overlay.insert(entry);
    return completer.future;
  }

  Future<void> _buyHint() async {
    if (_phase != RoundPhase.asking) return;
    final ok = await widget.store.spendCoins(50);
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(s.hintNotEnoughCoins),
        duration: Duration(seconds: 1),
      ));
      return;
    }
    setState(() => _hintUsed = true);
  }

  int _pointsFor(bool correct) {
    _streak++;
    if (_streak > _bestStreak) _bestStreak = _streak;
    var extra = _streak - 1;
    if (extra > 4) extra = 4;
    return 100 + 5 * _secondsLeft + 20 * extra;
  }

  void _notifyFeedback(bool correct) {
    if (widget.store.hapticEnabled) {
      HapticFeedback.lightImpact();
    }
    if (widget.store.sfxEnabled) {
      SoundService.play(correct ? SoundEffect.correct : SoundEffect.wrong);
    }
  }

  Future<void> _next() async {
    if (_tutorial) {
      await _finish();
      return;
    }
    if (_mode == GameMode.shift ||
        _mode == GameMode.review ||
        _mode == GameMode.daily) {
      if (_index < _puzzles.length - 1) {
        setState(() => _index++);
        _startRound();
      } else if (_mode == GameMode.review || _mode == GameMode.daily) {
        await _finishMode();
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
    await _pendingOutcome;
    if (widget.store.sfxEnabled) {
      SoundService.play(SoundEffect.open);
    }
    if (_tutorial) {
      await widget.store.setTutorialDone(true);
      await AnalyticsService.logTutorialComplete();
      if (!mounted) return;
      _pushReplacement(TutorialDoneScreen(
          data: widget.data, store: widget.store));
      return;
    }
    final before = widget.store.totalCorrect;
    final tierBefore = widget.store.unlockedTier;
    await widget.store.addCorrect(_correctCount);
    final tierAfter = widget.store.unlockedTier;
    final unlockedNewTier = tierAfter > tierBefore;
    await widget.store.setShiftsPlayed(widget.store.shiftsPlayed + 1);
    await widget.store.setMaxTierPlayed(tierAfter);
    final record = _score > widget.store.highScore;
    if (record) await widget.store.setHighScore(_score);
    final after = widget.store.totalCorrect;
    final newItems = widget.data.items
        .where((i) => i.unlockAt > before && i.unlockAt <= after)
        .toList();
    final threeStars = _correctCount >= 5;
    final stars = threeStars
        ? 3
        : _correctCount == 4
            ? 2
            : _correctCount == 3
                ? 1
                : 0;
    final reward = await widget.store.registerSession(
      correct: _correctCount,
      newItems: newItems.length,
      score: _score,
      mode: GameMode.shift,
      bestStreak: _bestStreak,
      attempts: _results.length,
      vipServed: _vipServed,
      threeStars: threeStars,
    );
    if (unlockedNewTier) {
      await AnalyticsService.logUnlockTier(
        tier: tierAfter,
        totalUnlockedItems: widget.store.unlockedItemCount,
      );
    }
    await AnalyticsService.logShiftEnd(
      mode: GameMode.shift,
      score: _score,
      correct: _correctCount,
      total: _results.length,
      stars: stars,
      record: record,
      newItems: newItems.length,
      coinsEarned: reward.coinsEarned,
      vipServed: _vipServed,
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
      unlockedNewTier: unlockedNewTier,
    ));
  }

  Future<void> _finishMode() async {
    _timer?.cancel();
    await _pendingOutcome;
    if (widget.store.sfxEnabled) SoundService.play(SoundEffect.open);
    final record = _mode == GameMode.review
        ? false
        : _mode == GameMode.daily
            ? _score > widget.store.dailyChallengeScore
            : _score >
                (_mode == GameMode.blitz
                    ? widget.store.highScoreBlitz
                    : widget.store.highScoreEndless);
    var dailyBonus = 0;
    if (_mode == GameMode.daily) {
      dailyBonus = await widget.store.saveDailyChallengeResult(
        score: _score,
        pattern: List.of(_dailyPattern),
      );
    }
    final reward = await widget.store.registerSession(
      correct: _correctCount,
      newItems: 0,
      score: _score,
      mode: _mode,
      bestStreak: _bestStreak,
      attempts: _results.length,
      vipServed: _vipServed,
    );
    await AnalyticsService.logShiftEnd(
      mode: _mode,
      score: _score,
      correct: _correctCount,
      total: _results.length,
      stars: 0,
      record: record,
      newItems: 0,
      coinsEarned: reward.coinsEarned,
      vipServed: _vipServed,
    );
    if (!mounted) return;
    final best = switch (_mode) {
      GameMode.blitz => widget.store.highScoreBlitz,
      GameMode.endless => widget.store.highScoreEndless,
      _ => _correctCount,
    };
    _pushReplacement(ModeEndScreen(
      mode: _mode,
      data: widget.data,
      store: widget.store,
      score: _score,
      correctCount: _correctCount,
      results: List.of(_results),
      best: best,
      record: record,
      coinsEarned: reward.coinsEarned + dailyBonus,
      quests: reward.completedQuests,
      pattern: _mode == GameMode.daily ? List.of(_dailyPattern) : const [],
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

  void _pauseTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _resumeTimerIfAsking() {
    if (_noTimer || _pausedByDialog || _phase != RoundPhase.asking) return;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  Future<T?> _runPausedDialog<T>(Future<T?> Function() openDialog) async {
    _pausedByDialog = true;
    _pauseTimer();
    try {
      return await openDialog();
    } finally {
      _pausedByDialog = false;
      if (mounted) _resumeTimerIfAsking();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_noTimer) return;
    if (state == AppLifecycleState.paused && _phase == RoundPhase.asking) {
      _pauseTimer();
    } else if (state == AppLifecycleState.resumed) {
      _resumeTimerIfAsking();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _allowPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _showPauseDialog();
      },
      child: Scaffold(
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
                if (!_noTimer)
                  TimerBar(
                    secondsLeft:
                        _mode == GameMode.blitz ? _blitzLeft : _secondsLeft,
                    totalSeconds: _roundTotal,
                  ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: min(280 * scale, constraints.maxHeight * 0.34),
                  ),
                  child: KeyedSubtree(
                    key: _basketKey,
                    child: _buildBubble(scale),
                  ),
                ),
                Expanded(child: _buildShelf(narrow, scale)),
              ],
            );
          }),
        ),
      ),
    );
  }

  String get _customerChip {
    if (_tutorial) return s.tutorialRound;
    return switch (_mode) {
      GameMode.shift => s.customerProgress(_index + 1, _puzzles.length),
      GameMode.daily => 'Ngày ${_index + 1}/${_puzzles.length}',
      GameMode.blitz => s.correctCount(_correctCount),
      GameMode.endless => '❤️ x$_lives',
      GameMode.review => s.reviewProgress(_index + 1, _puzzles.length),
    };
  }

  Widget _buildTopBar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 6, 4, 2),
          child: Row(
            children: [
              IconButton(
                tooltip: s.pauseQuitTooltip,
                visualDensity: VisualDensity.compact,
                onPressed: _showPauseDialog,
                icon: const Icon(Icons.pause_rounded),
                color: GameColors.primary,
              ),
              Flexible(
                  child: _fitChip(_chip(_customerChip))),
              const SizedBox(width: 6),
              Flexible(
                  child: _fitChip(
                      _chip(_noTimer ? s.noTimer : s.scoreChip(_score)))),
              if (!_tutorial && _streak >= 2) ...[
                const SizedBox(width: 6),
                Flexible(child: _fitChip(_chip('🔥 x$_streak'))),
              ],
              if (!_tutorial) ...[
                const SizedBox(width: 6),
                Flexible(child: _fitChip(_coinChip(widget.store.coins))),
              ],
              const Spacer(),
              if (!_noTimer)
                IconButton(
                  tooltip: s.buyHint,
                  visualDensity: VisualDensity.compact,
                  onPressed:
                      _phase == RoundPhase.asking && !_hintUsed ? _buyHint : null,
                  icon: Icon(
                    _hintUsed ? Icons.lightbulb : Icons.lightbulb_outline,
                    color: _hintUsed ? GameColors.yellow : null,
                  ),
                ),
              IconButton(
                tooltip: s.audioTooltip,
                visualDensity: VisualDensity.compact,
                onPressed: _showAudioSettings,
                icon: Icon(widget.store.anyAudioEnabled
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

  Widget _coinChip(int coins) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: GameColors.paper,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: GameColors.woodDark),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CoinIcon(size: 17),
            const SizedBox(width: 5),
            Text(
              '$coins',
              style: const TextStyle(
                fontFamily: 'serif',
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );

  Widget _buildBubble(double scale) {
    final bubble = SpeechBubble(
      customerName: _puzzle.customerName,
      customerEmoji: _puzzle.customerEmoji,
      dialogue: _puzzle.dialogue,
      note: _bantLine,
      scale: scale,
      isVip: _isVipRound,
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
    final shelfLv = widget.store.upgradeLevel(UpgradeKind.shelf);
    final shelfBorderColor = switch (shelfLv) {
      >= 3 => GameColors.yellow,
      2 => GameColors.orange,
      _ => GameColors.woodDark,
    };
    // Trên màn rộng (tablet) giới hạn bề ngang kệ để thẻ không phóng quá to.
    final shelf = Container(
      margin: const EdgeInsets.fromLTRB(12, 2, 12, 8),
      decoration: BoxDecoration(
        color: GameColors.wood,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: shelfBorderColor,
          width: shelfLv >= 3 ? 3 : 2,
        ),
        boxShadow: shelfLv >= 2
            ? [
                BoxShadow(
                  color: shelfBorderColor.withValues(alpha: 0.28),
                  blurRadius: shelfLv >= 3 ? 8 : 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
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
    return KeyedSubtree(
      key: _cardKeys.putIfAbsent(id, () => GlobalKey()),
      child: ItemCard(
        item: item,
        mark: mark,
        hinted: _hintUsed &&
            _phase == RoundPhase.asking &&
            id == _puzzle.correctItemId,
        onInfo: () => _showItemImageDialog(item),
        onTap: _phase == RoundPhase.asking ? () => _onTapItem(id) : null,
      ),
    );
  }

  Future<void> _showItemImageDialog(Item item) {
    return _runPausedDialog(
      () => showDialog(
        context: context,
        builder: (_) => ItemImageDialog(item: item),
      ),
    );
  }

  Future<void> _showAudioSettings() async {
    await _runPausedDialog(
      () => showDialog(
        context: context,
        builder: (_) => AudioSettingsDialog(store: widget.store),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _showPauseDialog() async {
    final shouldExit = await _runPausedDialog<bool>(
      () => showDialog<bool>(
        context: context,
        builder: (dialogContext) => Dialog(
          backgroundColor: GameColors.paper,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: GameColors.woodDark, width: 2.5),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    s.pauseTitle,
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: GameColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _tutorial
                        ? s.pauseTrainingBody
                        : s.pauseBody,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, height: 1.35),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: GameColors.primary,
                        foregroundColor: GameColors.paper,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                      child: Text(
                        s.continuePlaying,
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                      child: Text(
                        s.quitToHome,
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    if (shouldExit == true && mounted) {
      setState(() => _allowPop = true);
      Navigator.of(context).pop();
    }
  }

  Future<void> _showResultDialog() async {
    final result = _results.last;
    final correctItem = widget.data.itemById(_puzzle.correctItemId);
    final banter = widget.data.banter;
    final String title;
    final String reason;
    final String reaction;
    if (result.correct) {
      title = s.feedbackCorrect;
      reason = _puzzle.explanation;
      reaction = banter.pick(banter.correct);
    } else if (result.timedOut) {
      title = s.feedbackTimedOut;
      reason = '${s.answerIs(correctItem.name)} ${_puzzle.explanation}';
      reaction = banter.pick(banter.timeout);
    } else {
      final chosen = widget.data.itemById(result.chosenItemId!);
      title = s.feedbackWrong;
      reason =
          '${s.doesNotFit(chosen.name)} ${_puzzle.wrongExplanations[result.chosenItemId] ?? _puzzle.explanation}';
      reaction = banter.pick(banter.wrong);
    }
    final buttonLabel = _tutorial
        ? s.btnPracticeDone
        : (_mode == GameMode.shift
            ? (_lastRound ? s.btnEndShift : s.btnNextCustomer)
            : (_mode == GameMode.review
                ? (_lastRound ? s.btnReviewDone : s.btnNextQuestion)
                : s.btnContinueArrow));
    final banner = result.correct ? SceneKind.correct : SceneKind.wrong;
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => FeedbackPanel(
        title: title,
        reason: reason,
        reaction: reaction,
        pointsLabel: result.correct && !_noTimer ? '+${result.points}' : null,
        buttonLabel: buttonLabel,
        bannerKind: banner,
        scale: _scale,
        reactionCorrect: result.correct,
        onNext: () {
          Navigator.of(dialogContext).pop();
          _next();
        },
      ),
    );
  }
}
