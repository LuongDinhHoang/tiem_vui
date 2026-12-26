import 'package:flutter/material.dart';

class IconPalette {
  // Palette cổ điển 9x-2000: trầm, ngả giấy ố, đỏ gạch, xanh rêu.
  static const outline = Color(0xFF5D4037);
  static const primary = Color(0xFF1E5B4F);
  static const white = Color(0xFFFDF8EC);
  static const cream = Color(0xFFF6E7C1);
  static const yellow = Color(0xFFD99A2B);
  static const orange = Color(0xFFC97A2E);
  static const deepOrange = Color(0xFFB45F22);
  static const red = Color(0xFFB23A2A);
  static const redSoft = Color(0xFFD98E7E);
  static const pink = Color(0xFFD4A0A6);
  static const lightBlue = Color(0xFFBCCFCC);
  static const blue = Color(0xFF6E9E96);
  static const deepBlue = Color(0xFF3E6B63);
  static const teal = Color(0xFF5E8C7E);
  static const green = Color(0xFF6F9A5F);
  static const mint = Color(0xFFC9D8BE);
  static const purple = Color(0xFF8E7B9E);
  static const deepPurple = Color(0xFF6B5B7A);
  static const brown = Color(0xFF8D6E63);
  static const darkBrown = Color(0xFF6D4C41);
  static const beige = Color(0xFFEBD9B4);
  static const straw = Color(0xFFDCC37E);
  static const amber = Color(0xFFCFA05E);
  static const silver = Color(0xFFBDB8AC);
  static const spongeYellow = Color(0xFFE3D27E);
  static const spongeDark = Color(0xFFB98E2F);
  static const wood = Color(0xFFA9763F);

  // Màu bổ sung đồng bộ với ảnh thực tế vật tư (giữ nét ấm retro).
  static const charcoal = Color(0xFF3A3633);
  static const slate = Color(0xFF5D5954);
  static const steel = Color(0xFFC9C7C0);
  static const steelDark = Color(0xFF8C8982);
  static const pureWhite = Color(0xFFFAF8F2);
  static const rainYellow = Color(0xFFF0CB46);
  static const rainYellowDark = Color(0xFFD6AE2D);
  static const royalBlue = Color(0xFF28589C);
  static const navyBlue = Color(0xFF1E3E73);
  static const skyBlue = Color(0xFF6DAAD4);
  static const skyBlueDark = Color(0xFF4782B0);
  static const berryPink = Color(0xFFD94A7B);
  static const berryPinkDark = Color(0xFFB3325F);
  static const hotPink = Color(0xFFE84C84);
  static const hotPinkDark = Color(0xFFC23064);
  static const vividOrange = Color(0xFFE86C28);
  static const vividOrangeDark = Color(0xFFC24F15);
  static const brightRed = Color(0xFFD94436);
  static const emerald = Color(0xFF1D9E6C);
  static const spongeGreen = Color(0xFF2C7A42);
  static const spongeGreenDark = Color(0xFF1E572E);
  static const limeGreen = Color(0xFF82CF56);
  static const limeGreenLight = Color(0xFFBBE693);
  static const limeGreenDark = Color(0xFF5EA83A);
  static const olive = Color(0xFF6B6A58);
  static const foamYellow = Color(0xFFEDD64B);
  static const foamYellowDark = Color(0xFFD4B72A);
  static const clipCream = Color(0xFFDAD58E);
  static const clipCreamDark = Color(0xFFB8B26E);
  static const sprayYellow = Color(0xFFBEBF6A);
  static const sprayYellowBright = Color(0xFFE3DC3E);
  static const sprayYellowDark = Color(0xFF989A4B);
  static const wipeYellow = Color(0xFFF3EC9D);
  static const wipeYellowDark = Color(0xFFDCD175);
  static const rubberTan = Color(0xFFE6A357);
  static const rubberTanDark = Color(0xFFC47D33);
}

Paint fillPaint(Color color) => Paint()..color = color;

Paint strokePaint(Color color, {double width = 2}) => Paint()
  ..style = PaintingStyle.stroke
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round
  ..color = color;

abstract class ItemIconPainter extends CustomPainter {
  const ItemIconPainter();

  static const space = 48.0;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / space, size.height / space);
    draw(canvas);
  }

  void draw(Canvas canvas);

  @override
  bool shouldRepaint(covariant ItemIconPainter oldDelegate) => false;
}

void rr(Canvas canvas, Rect rect, double radius,
    {Color? fill, Color? stroke, double strokeWidth = 2}) {
  final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));
  if (fill != null) canvas.drawRRect(rrect, fillPaint(fill));
  if (stroke != null) {
    canvas.drawRRect(rrect, strokePaint(stroke, width: strokeWidth));
  }
}

void circle(Canvas canvas, Offset center, double radius,
    {Color? fill, Color? stroke, double strokeWidth = 2}) {
  if (fill != null) canvas.drawCircle(center, radius, fillPaint(fill));
  if (stroke != null) {
    canvas.drawCircle(center, radius,
        strokePaint(stroke, width: strokeWidth));
  }
}

void oval(Canvas canvas, Rect rect, {Color? fill, Color? stroke}) {
  if (fill != null) canvas.drawOval(rect, fillPaint(fill));
  if (stroke != null) canvas.drawOval(rect, strokePaint(stroke, width: 2));
}

void ring(Canvas canvas, Rect rect, Color color, {double width = 3.5}) {
  canvas.drawOval(rect, strokePaint(color, width: width));
}

void line(Canvas canvas, Offset a, Offset b, Color color, {double width = 2}) {
  canvas.drawLine(a, b, strokePaint(color, width: width));
}

void shape(Canvas canvas, Path path, {Color? fill, Color? stroke, double strokeWidth = 2}) {
  if (fill != null) canvas.drawPath(path, fillPaint(fill));
  if (stroke != null) canvas.drawPath(path, strokePaint(stroke, width: strokeWidth));
}
