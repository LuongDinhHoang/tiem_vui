import 'dart:math';

import 'package:flutter/material.dart';

import '../game_theme.dart';

class ConfettiPainter extends CustomPainter {
  final double progress;

  const ConfettiPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    const colors = [
      GameColors.primary,
      GameColors.orange,
      GameColors.yellow,
      GameColors.green,
      GameColors.red,
      GameColors.sky,
    ];
    for (var i = 0; i < 42; i++) {
      final rand = Random(i);
      final delay = rand.nextDouble() * 0.25;
      final t = ((progress - delay) / 0.75).clamp(0.0, 1.0);
      if (t <= 0 || t >= 1) continue;
      final x = rand.nextDouble() * size.width;
      final y = t * size.height * 1.15;
      final w = 5.0 + rand.nextDouble() * 5;
      final h = 8.0 + rand.nextDouble() * 6;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rand.nextDouble() * 6.28 + t * 5);
      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: w, height: h),
        Paint()..color = colors[i % colors.length],
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
