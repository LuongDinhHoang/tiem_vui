import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'scene_painters.dart';

enum SceneKind { shopfront, homeShop, closing, shelf, welcome, awningStrip, correct, wrong }

class SceneBanner extends StatefulWidget {
  final SceneKind kind;
  final int shelfLevel;
  final int signLevel;
  final int counterLevel;
  final Set<String> activeDecor;

  const SceneBanner({
    super.key,
    required this.kind,
    this.shelfLevel = 0,
    this.signLevel = 0,
    this.counterLevel = 0,
    this.activeDecor = const {},
  });

  /// Công tắc cho phép bật animation cảnh "sống" (loop vô hạn). Test tắt đi
  /// để `pumpAndSettle` không bị treo vì animation lặp.
  static bool ambientEnabled = true;

  static const _ambientKinds = {
    SceneKind.homeShop,
    SceneKind.shopfront,
    SceneKind.closing,
    SceneKind.shelf,
  };

  @override
  State<SceneBanner> createState() => _SceneBannerState();
}

class _SceneBannerState extends State<SceneBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ambient;

  @override
  void initState() {
    super.initState();
    _ambient = AnimationController(
        vsync: this, duration: const Duration(seconds: 5), value: 0.5);
  }

  bool get _isAmbientKind =>
      SceneBanner.ambientEnabled &&
      SceneBanner._ambientKinds.contains(widget.kind);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animate = _isAmbientKind && !MediaQuery.of(context).disableAnimations;
    if (animate) {
      if (!_ambient.isAnimating) {
        _ambient.repeat(reverse: widget.kind != SceneKind.homeShop);
      }
    } else {
      _ambient.stop();
      _ambient.value = 0.5;
    }
  }

  @override
  void dispose() {
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final painter = switch (widget.kind) {
      SceneKind.shopfront => const ShopfrontPainter(),
      SceneKind.homeShop => HomeShopPainter(
          shelfLevel: widget.shelfLevel,
          signLevel: widget.signLevel,
          counterLevel: widget.counterLevel,
          activeDecor: widget.activeDecor,
        ),
      SceneKind.closing => const ClosingScenePainter(),
      SceneKind.shelf => const ShelfScenePainter(),
      SceneKind.welcome => const WelcomeScenePainter(),
      SceneKind.awningStrip => const AwningStripPainter(),
      SceneKind.correct => const CorrectScenePainter(),
      SceneKind.wrong => const WrongScenePainter(),
    };
    final aspect =
        widget.kind == SceneKind.awningStrip ? 320 / 28.0 : 320 / 120.0;
    final animate = _isAmbientKind && !MediaQuery.of(context).disableAnimations;

    Widget scene = CustomPaint(painter: painter);
    if (animate) {
      scene = AnimatedBuilder(
        animation: _ambient,
        builder: (context, _) {
          final phase = _ambient.value;
          final sway = widget.kind == SceneKind.homeShop
              ? 0.0
              : math.sin(phase * 2 * math.pi) * 1.2;
          final animatedPainter = widget.kind == SceneKind.homeShop
              ? HomeShopPainter(
                  shelfLevel: widget.shelfLevel,
                  signLevel: widget.signLevel,
                  counterLevel: widget.counterLevel,
                  activeDecor: widget.activeDecor,
                  phase: phase,
                )
              : painter;
          return Stack(
            children: [
              Positioned.fill(
                child: Transform.translate(
                  offset: Offset(0, sway),
                  child: CustomPaint(painter: animatedPainter),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: LivingOverlayPainter(phase),
                  ),
                ),
              ),
            ],
          );
        },
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: AspectRatio(
          aspectRatio: aspect,
          child: scene,
        ),
      ),
    );
  }
}

/// Hiệu ứng "sống": khói bốc lên, đèn dầu nhấp nháy ấm, bụi lơ lửng.
/// Vẽ theo kích thước thật của khung tranh nên không phụ thuộc bố cục cảnh.
class LivingOverlayPainter extends CustomPainter {
  final double phase;

  const LivingOverlayPainter(this.phase);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Đèn ấm nhấp nháy ở góc trái-trên.
    final glowPulse = 0.5 + 0.5 * math.sin(phase * 2 * math.pi);
    final glowCenter = Offset(w * 0.16, h * 0.4);
    final glowRadius = w * (0.10 + 0.02 * glowPulse);
    canvas.drawCircle(
      glowCenter,
      glowRadius,
      Paint()
        ..color = const Color(0xFFFFD98A)
            .withValues(alpha: 0.10 + 0.08 * glowPulse),
    );

    // Khói bốc lên ở giữa-dưới (nồi/ấm).
    final steamX = w * 0.62;
    for (var i = 0; i < 3; i++) {
      final offset = (phase + i / 3) % 1.0;
      final y = h * 0.62 - offset * h * 0.34;
      final sway = math.sin((offset + i) * math.pi * 2) * w * 0.012;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = math.max(1.0, w * 0.004)
        ..color = const Color(0xFFEDE7DA)
            .withValues(alpha: 0.35 * (1 - offset));
      canvas.drawCircle(Offset(steamX + sway, y), w * 0.02, paint);
    }

    // Bụi lơ lửng.
    final motePaint = Paint()
      ..color = const Color(0xFFFFF4D0).withValues(alpha: 0.35);
    for (var i = 0; i < 6; i++) {
      final seed = i * 1.7;
      final dx = (w * (0.1 + 0.8 * ((seed % 1.0)))) +
          math.sin(phase * 2 * math.pi + seed) * w * 0.015;
      final dy = (h * (0.2 + 0.6 * (((seed * 1.3) % 1.0)))) -
          ((phase + i / 6) % 1.0) * h * 0.12;
      canvas.drawCircle(Offset(dx, dy), math.max(0.8, w * 0.0035), motePaint);
    }
  }

  @override
  bool shouldRepaint(covariant LivingOverlayPainter oldDelegate) =>
      oldDelegate.phase != phase;
}
