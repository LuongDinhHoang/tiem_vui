import 'package:flutter/material.dart';

import '../../game_theme.dart';

/// Nền gạch bông kiểu nhà xưa: ô lát 44px, hoa văn hình thoi + chấm,
/// màu nhạt để không tranh chấp với nội dung.
class GachBongBackground extends StatelessWidget {
  final Widget child;

  const GachBongBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _GachBongPainter(),
      size: Size.infinite,
      child: child,
    );
  }
}

class _GachBongPainter extends CustomPainter {
  const _GachBongPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = GameColors.woodDark.withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final dot = Paint()..color = GameColors.brick.withValues(alpha: 0.08);
    const tile = 44.0;
    for (double y = 0; y < size.height; y += tile) {
      for (double x = 0; x < size.width; x += tile) {
        final c = Offset(x + tile / 2, y + tile / 2);
        final r = tile * 0.28;
        final path = Path()
          ..moveTo(c.dx, c.dy - r)
          ..lineTo(c.dx + r, c.dy)
          ..lineTo(c.dx, c.dy + r)
          ..lineTo(c.dx - r, c.dy)
          ..close();
        canvas.drawPath(path, line);
        canvas.drawCircle(c, 2.5, dot);
        canvas.drawCircle(Offset(x, y), 1.5, dot);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _GachBongPainter oldDelegate) => false;
}
