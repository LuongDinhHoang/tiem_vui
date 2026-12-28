import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../services/data_loader.dart';
import '../services/progress_store.dart';
import '../widgets/banners/scene_banner.dart';
import '../widgets/confetti_painter.dart';
import '../widgets/retro/gach_bong_background.dart';
import 'game_screen.dart';
import '../l10n/strings.dart';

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

class _TutorialDoneScreenState extends State<TutorialDoneScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _confetti;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _confetti =
        AnimationController(vsync: this, duration: const Duration(seconds: 4));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!MediaQuery.of(context).disableAnimations) {
      _confetti.forward();
    }
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SceneBanner(kind: SceneKind.welcome),
        const SizedBox(height: 12),
        Text(
          s.tutorialDoneTitle,
          style: TextStyle(
              fontFamily: 'serif',
              fontSize: 30,
              fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            s.tutorialDoneBody,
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
          child: Text(s.firstShiftStart,
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800)),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(s.home),
        ),
      ],
    );
    if (!reduceMotion) {
      content = TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 520),
        curve: Curves.easeOutBack,
        builder: (context, t, child) => Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.scale(scale: 0.92 + 0.08 * t, child: child),
        ),
        child: content,
      );
    }
    return Scaffold(
      body: GachBongBackground(
        child: Stack(
          children: [
            SafeArea(
              child: Center(
                child: SingleChildScrollView(child: content),
              ),
            ),
            if (!reduceMotion)
              Positioned.fill(
                child: IgnorePointer(
                  child: AnimatedBuilder(
                    animation: _confetti,
                    builder: (context, _) => CustomPaint(
                      painter: ConfettiPainter(_confetti.value),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
