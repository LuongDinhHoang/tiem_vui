import 'package:flutter/material.dart';

import '../../models/shop_cosmetic.dart';

/// Nền gạch bông kiểu nhà xưa: giữ nguyên hoa văn hình thoi nét mảnh + chấm,
/// đổi màu nền toàn app theo chủ đề đã chọn trong Trang trí.
class GachBongBackground extends StatelessWidget {
  final Widget child;

  const GachBongBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: activeTileTheme,
      builder: (context, themeId, _) {
        final theme = ShopCosmetics.tileById(themeId);
        return Material(
          color: theme.baseColor,
          child: CustomPaint(
            painter: _GachBongPainter(
              lineColor: theme.lineColor.withValues(alpha: 0.10),
              dotColor: theme.dotColor.withValues(alpha: 0.08),
            ),
            size: Size.infinite,
            child: child,
          ),
        );
      },
    );
  }
}

class _GachBongPainter extends CustomPainter {
  final Color lineColor;
  final Color dotColor;

  const _GachBongPainter({
    required this.lineColor,
    required this.dotColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final dot = Paint()..color = dotColor;
    const tile = 44.0;
    for (double y = 0; y < size.height; y += tile) {
      for (double x = 0; x < size.width; x += tile) {
        final c = Offset(x + tile / 2, y + tile / 2);
        const r = tile * 0.28;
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
  bool shouldRepaint(covariant _GachBongPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor || oldDelegate.dotColor != dotColor;
}
