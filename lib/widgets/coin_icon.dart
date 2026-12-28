import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../game_theme.dart';

/// Biểu tượng đồng xu lấy cảm hứng từ đồng xu kim loại Việt Nam 2003
/// (màu đồng vàng ánh kim, viền gờ nổi, ngôi sao 5 cánh & vòng bông lúa cách điệu).
class CoinIcon extends StatelessWidget {
  final double size;

  const CoinIcon({super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: const _VnCoinPainter()),
    );
  }
}

class _VnCoinPainter extends CustomPainter {
  const _VnCoinPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final c = Offset(size.width / 2, size.height / 2);
    final r = s * 0.47;

    // 1. Nền đồng vàng ánh kim (gradient chéo giống ánh phản chiếu kim loại)
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFF3DE92),
          Color(0xFFD2A84E),
          Color(0xFF9F782C),
          Color(0xFFD9B45C),
        ],
        stops: [0.0, 0.35, 0.72, 1.0],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    canvas.drawCircle(c, r, bodyPaint);

    // 2. Viền ngoài gờ nổi
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.0, s * 0.065)
        ..color = GameColors.woodDark,
    );

    // 3. Gờ sáng bên trong viền
    canvas.drawCircle(
      c,
      r * 0.87,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(0.7, s * 0.04)
        ..color = const Color(0xFFFFF1B8).withValues(alpha: 0.75),
    );

    // 4. Mặt lõm trung tâm đồng xu
    final innerR = r * 0.78;
    final innerPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFAD8434),
          Color(0xFFCFA54B),
          Color(0xFF8C6622),
        ],
      ).createShader(Rect.fromCircle(center: c, radius: innerR));
    canvas.drawCircle(c, innerR, innerPaint);

    // 5. Vòng chữ/hạt cách điệu quanh mép trong
    final dotPaint = Paint()
      ..color = const Color(0xFFFFEEAE).withValues(alpha: 0.7);
    const dotCount = 14;
    final dotOrbit = r * 0.70;
    final dotR = math.max(0.45, s * 0.024);
    for (var i = 0; i < dotCount; i++) {
      final a = -math.pi / 2 + (2 * math.pi * i / dotCount);
      canvas.drawCircle(
        Offset(c.dx + math.cos(a) * dotOrbit, c.dy + math.sin(a) * dotOrbit),
        dotR,
        dotPaint,
      );
    }

    // 6. Vòng bông lúa hai bên cách điệu
    final wreathPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = math.max(1.0, s * 0.065)
      ..color = const Color(0xFFFFEEAE);
    final wreathRect = Rect.fromCircle(center: c, radius: r * 0.48);
    // Nhánh trái & nhánh phải
    canvas.drawArc(wreathRect, math.pi * 0.68, math.pi * 0.72, false, wreathPaint);
    canvas.drawArc(wreathRect, -math.pi * 0.40, math.pi * 0.72, false, wreathPaint);

    // 7. Dải băng đáy vòng bông lúa
    final ribbonRect = Rect.fromCenter(
      center: Offset(c.dx, c.dy + r * 0.40),
      width: r * 0.64,
      height: r * 0.20,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(ribbonRect, Radius.circular(r * 0.08)),
      Paint()..color = const Color(0xFFFFEEAE),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(ribbonRect, Radius.circular(r * 0.08)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(0.5, s * 0.025)
        ..color = const Color(0xFF704E18),
    );

    // 8. Ngôi sao 5 cánh dập nổi ở tâm trên
    final starCenter = Offset(c.dx, c.dy - r * 0.08);
    final starOuter = r * 0.29;
    final starInner = starOuter * 0.42;
    final starPath = _starPath(starCenter, starOuter, starInner);
    // Bóng dập chìm nhẹ
    canvas.save();
    canvas.translate(s * 0.015, s * 0.02);
    canvas.drawPath(
      starPath,
      Paint()..color = const Color(0xFF5D3E10).withValues(alpha: 0.7),
    );
    canvas.restore();
    // Ngôi sao sáng
    canvas.drawPath(
      starPath,
      Paint()..color = const Color(0xFFFFF4C2),
    );
  }

  Path _starPath(Offset center, double outerR, double innerR) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outerR : innerR;
      final angle = -math.pi / 2 + i * math.pi / 5;
      final p = Offset(
        center.dx + math.cos(angle) * r,
        center.dy + math.sin(angle) * r,
      );
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
