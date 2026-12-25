import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../item_icons/icon_base.dart';
import '../retro/old_lady_painter.dart';

const bannerWidth = 320.0;
const bannerHeight = 120.0;

abstract class ScenePainter extends CustomPainter {
  const ScenePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / bannerWidth, size.width / bannerWidth);
    draw(canvas);
  }

  void draw(Canvas canvas);

  @override
  bool shouldRepaint(covariant ScenePainter oldDelegate) => false;
}

void drawAwning(Canvas canvas, Rect rect, {double scallop = 8}) {
  const o = IconPalette.outline;
  final stripeW = rect.width / 10;
  for (var i = 0; i < 10; i++) {
    final color = i.isEven ? IconPalette.primary : IconPalette.white;
    final stripe = Rect.fromLTWH(
        rect.left + i * stripeW, rect.top, stripeW, rect.height);
    rr(canvas, stripe, 0, fill: color);
    oval(canvas,
        Rect.fromLTWH(stripe.left, rect.bottom - scallop, stripeW, scallop * 2),
        fill: color);
    canvas.drawArc(
        Rect.fromLTWH(
            stripe.left, rect.bottom - scallop, stripeW, scallop * 2),
        0,
        3.14159,
        false,
        strokePaint(o));
  }
  line(canvas, Offset(rect.left, rect.top), Offset(rect.right, rect.top), o,
      width: 2);
}

void drawShop(Canvas canvas) {
  const o = IconPalette.outline;
  rr(canvas, const Rect.fromLTWH(0, 44, 320, 76), 0, fill: IconPalette.beige);
  line(canvas, const Offset(0, 44), const Offset(320, 44), o);
  // vệt ố tường dưới mái hiên
  for (final x in const [22.0, 118.0, 262.0]) {
    rr(canvas, Rect.fromLTWH(x, 46, 3, 10 + x % 16), 0,
        fill: IconPalette.brown.withValues(alpha: 0.16));
  }
  // cửa chớp gỗ hai bên
  for (final x in const [40.0, 210.0]) {
    rr(canvas, Rect.fromLTWH(x, 58, 70, 50), 6,
        fill: IconPalette.brown, stroke: o);
    rr(canvas, Rect.fromLTWH(x + 4, 62, 62, 42), 3,
        fill: IconPalette.darkBrown);
    for (var ly = 66.0; ly < 102; ly += 6) {
      line(canvas, Offset(x + 7, ly), Offset(x + 63, ly), IconPalette.brown,
          width: 2.4);
    }
  }
  // cửa gỗ giữa
  rr(canvas, const Rect.fromLTWH(130, 58, 60, 62), 8,
      fill: IconPalette.brown, stroke: o);
  for (final dx in const [12.0, 26.0, 40.0]) {
    line(canvas, Offset(130 + dx, 64), Offset(130 + dx, 112),
        IconPalette.darkBrown.withValues(alpha: 0.65), width: 1.2);
  }
  circle(canvas, const Offset(180, 92), 3, fill: o);
  rr(canvas, const Rect.fromLTWH(198, 94, 26, 26), 4,
      fill: IconPalette.deepOrange, stroke: o);
  circle(canvas, const Offset(211, 88), 10,
      fill: IconPalette.green, stroke: o);
  line(canvas, const Offset(140, 44), const Offset(140, 56), o);
  line(canvas, const Offset(180, 44), const Offset(180, 56), o);
  // bảng hiệu gỗ cũ, chữ sơn mờ
  rr(canvas, const Rect.fromLTWH(116, 54, 88, 26), 4,
      fill: IconPalette.straw, stroke: o);
  rr(canvas, const Rect.fromLTWH(120, 58, 80, 18), 2,
      fill: IconPalette.beige.withValues(alpha: 0.7));
  line(canvas, const Offset(130, 67), const Offset(190, 67),
      IconPalette.redSoft, width: 4);
  line(canvas, const Offset(142, 71), const Offset(178, 71),
      IconPalette.redSoft.withValues(alpha: 0.6), width: 2);
  drawAwning(canvas, const Rect.fromLTWH(0, 8, 320, 36));
}

void drawSparkle(Canvas canvas, Offset center, double r, Color color) {
  shape(canvas, Path()
    ..moveTo(center.dx, center.dy - r)
    ..lineTo(center.dx + r * 0.3, center.dy - r * 0.3)
    ..lineTo(center.dx + r, center.dy)
    ..lineTo(center.dx + r * 0.3, center.dy + r * 0.3)
    ..lineTo(center.dx, center.dy + r)
    ..lineTo(center.dx - r * 0.3, center.dy + r * 0.3)
    ..lineTo(center.dx - r, center.dy)
    ..lineTo(center.dx - r * 0.3, center.dy - r * 0.3)
    ..close(), fill: color);
}

class ShopfrontPainter extends ScenePainter {
  const ShopfrontPainter();
  @override
  void draw(Canvas canvas) {
    drawShop(canvas);
    circle(canvas, const Offset(292, 24), 11,
        fill: IconPalette.yellow, stroke: IconPalette.outline);
  }
}

/// Home: cảnh tiệm có bà cụ đứng sau quầy bên phải.
class HomeShopPainter extends ScenePainter {
  const HomeShopPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    drawShop(canvas);
    // bà cụ thu nhỏ, đứng bên phải (trước cửa chớp phải)
    canvas.save();
    canvas.translate(165, 19);
    canvas.scale(0.42);
    drawOldLady(canvas);
    canvas.restore();
    // quầy gỗ bên phải che chân bà
    rr(canvas, const Rect.fromLTWH(150, 100, 170, 18), 0,
        fill: IconPalette.wood, stroke: o);
    rr(canvas, const Rect.fromLTWH(150, 100, 170, 4), 0,
        fill: IconPalette.straw);
    rr(canvas, const Rect.fromLTWH(150, 116, 170, 3), 0,
        fill: IconPalette.darkBrown);
    // đồ trên quầy
    rr(canvas, const Rect.fromLTWH(158, 88, 10, 12), 2,
        fill: IconPalette.green, stroke: o);
    rr(canvas, const Rect.fromLTWH(160, 82, 6, 7), 0, fill: IconPalette.green);
    rr(canvas, const Rect.fromLTWH(174, 92, 11, 8), 1, fill: IconPalette.red);
    circle(canvas, const Offset(296, 92), 8,
        fill: IconPalette.amber, stroke: o);
  }
}

class ClosingScenePainter extends ScenePainter {
  const ClosingScenePainter();
  @override
  void draw(Canvas canvas) {
    drawShop(canvas);
    circle(canvas, const Offset(294, 24), 10,
        fill: IconPalette.yellow, stroke: IconPalette.outline);
    circle(canvas, const Offset(291, 21), 2.2, fill: IconPalette.amber);
    circle(canvas, const Offset(297, 27), 1.5, fill: IconPalette.amber);
    circle(canvas, const Offset(160, 28), 13,
        fill: IconPalette.green, stroke: IconPalette.white, strokeWidth: 3);
    shape(canvas, Path()
      ..moveTo(153, 28)
      ..lineTo(158, 33)
      ..lineTo(168, 22),
        stroke: IconPalette.white, strokeWidth: 4);
    drawSparkle(canvas, const Offset(36, 22), 7, IconPalette.pink);
    drawSparkle(canvas, const Offset(70, 100), 6, IconPalette.teal);
    drawSparkle(canvas, const Offset(255, 95), 6, IconPalette.orange);
    circle(canvas, const Offset(100, 26), 3, fill: IconPalette.blue);
    circle(canvas, const Offset(285, 70), 3, fill: IconPalette.pink);
    circle(canvas, const Offset(20, 80), 3, fill: IconPalette.orange);
  }
}

class ShelfScenePainter extends ScenePainter {
  const ShelfScenePainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    circle(canvas, const Offset(30, 20), 2, fill: IconPalette.amber);
    circle(canvas, const Offset(290, 26), 2, fill: IconPalette.amber);
    circle(canvas, const Offset(160, 14), 2, fill: IconPalette.amber);
    line(canvas, const Offset(170, 0), const Offset(170, 10), o);
    rr(canvas, const Rect.fromLTWH(150, 10, 40, 20), 4,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(40, 48, 34, 30), 8,
        fill: IconPalette.teal, stroke: o);
    rr(canvas, const Rect.fromLTWH(44, 42, 26, 8), 2,
        fill: IconPalette.wood, stroke: o);
    rr(canvas, const Rect.fromLTWH(100, 44, 40, 34), 4,
        fill: IconPalette.orange, stroke: o);
    line(canvas, const Offset(120, 44), const Offset(120, 78),
        IconPalette.white, width: 3);
    rr(canvas, const Rect.fromLTWH(170, 46, 26, 32), 6,
        fill: IconPalette.lightBlue, stroke: o);
    rr(canvas, const Rect.fromLTWH(178, 38, 10, 10), 2,
        fill: IconPalette.deepBlue, stroke: o);
    rr(canvas, const Rect.fromLTWH(230, 50, 28, 28), 6,
        fill: IconPalette.red, stroke: o);
    rr(canvas, const Rect.fromLTWH(230, 60, 28, 8), 2,
        fill: IconPalette.white);
    circle(canvas, const Offset(286, 64), 14,
        fill: IconPalette.pink, stroke: o);
    line(canvas, const Offset(272, 64), const Offset(300, 64),
        IconPalette.white, width: 3);
    rr(canvas, const Rect.fromLTWH(16, 78, 288, 10), 3,
        fill: IconPalette.brown, stroke: o);
    shape(canvas, Path()
      ..moveTo(40, 88)
      ..lineTo(34, 98)
      ..lineTo(46, 98)
      ..close(), fill: IconPalette.brown, stroke: o);
    shape(canvas, Path()
      ..moveTo(280, 88)
      ..lineTo(274, 98)
      ..lineTo(286, 98)
      ..close(), fill: IconPalette.brown, stroke: o);
  }
}

class WelcomeScenePainter extends ScenePainter {
  const WelcomeScenePainter();
  @override
  void draw(Canvas canvas) {
    drawShop(canvas);
    circle(canvas, const Offset(290, 22), 13,
        fill: IconPalette.yellow, stroke: IconPalette.outline);
    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      line(
          canvas,
          Offset(290 + 17 * math.cos(angle), 22 + 17 * math.sin(angle)),
          Offset(290 + 23 * math.cos(angle), 22 + 23 * math.sin(angle)),
          IconPalette.orange,
          width: 2.5);
    }
    shape(canvas, Path()
      ..moveTo(52, 18)
      ..quadraticBezierTo(58, 12, 64, 18)
      ..moveTo(64, 18)
      ..quadraticBezierTo(70, 12, 76, 18),
        stroke: IconPalette.outline, strokeWidth: 2.5);
    shape(canvas, Path()
      ..moveTo(88, 26)
      ..quadraticBezierTo(93, 20, 98, 26)
      ..moveTo(98, 26)
      ..quadraticBezierTo(103, 20, 108, 26),
        stroke: IconPalette.outline, strokeWidth: 2.5);
    drawSparkle(canvas, const Offset(40, 100), 6, IconPalette.pink);
    drawSparkle(canvas, const Offset(280, 100), 6, IconPalette.teal);
  }
}

class AwningStripPainter extends ScenePainter {
  const AwningStripPainter();
  @override
  void draw(Canvas canvas) {
    drawAwning(canvas, const Rect.fromLTWH(0, 0, 320, 20), scallop: 7);
  }
}

class CorrectScenePainter extends ScenePainter {
  const CorrectScenePainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    circle(canvas, const Offset(30, 24), 3, fill: IconPalette.orange);
    circle(canvas, const Offset(60, 92), 3, fill: IconPalette.teal);
    circle(canvas, const Offset(292, 28), 3, fill: IconPalette.pink);
    circle(canvas, const Offset(264, 96), 3, fill: IconPalette.lightBlue);
    drawSparkle(canvas, const Offset(52, 54), 8, IconPalette.yellow);
    drawSparkle(canvas, const Offset(272, 62), 9, IconPalette.orange);
    drawSparkle(canvas, const Offset(160, 14), 6, IconPalette.pink);
    shape(canvas, Path()
      ..moveTo(130, 34)
      ..lineTo(190, 34)
      ..quadraticBezierTo(188, 74, 160, 80)
      ..quadraticBezierTo(132, 74, 130, 34)
      ..close(), fill: IconPalette.yellow, stroke: o);
    shape(canvas, Path()
      ..moveTo(130, 40)
      ..quadraticBezierTo(112, 42, 114, 56)
      ..quadraticBezierTo(116, 68, 132, 66), stroke: o, strokeWidth: 3);
    shape(canvas, Path()
      ..moveTo(190, 40)
      ..quadraticBezierTo(208, 42, 206, 56)
      ..quadraticBezierTo(204, 68, 188, 66), stroke: o, strokeWidth: 3);
    shape(canvas, Path()
      ..moveTo(152, 80)
      ..lineTo(168, 80)
      ..lineTo(166, 94)
      ..lineTo(154, 94)
      ..close(), fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(140, 94, 40, 10), 3,
        fill: IconPalette.deepOrange, stroke: o);
    drawSparkle(canvas, const Offset(160, 52), 10, IconPalette.white);
    line(canvas, const Offset(140, 42), const Offset(148, 42),
        IconPalette.white, width: 3);
  }
}

class WrongScenePainter extends ScenePainter {
  const WrongScenePainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    canvas.save();
    canvas.translate(110, 62);
    canvas.rotate(-0.45);
    rr(canvas, const Rect.fromLTWH(-26, -30, 52, 60), 10,
        fill: IconPalette.teal, stroke: o);
    rr(canvas, const Rect.fromLTWH(-20, -38, 40, 10), 3,
        fill: IconPalette.wood, stroke: o);
    rr(canvas, const Rect.fromLTWH(-16, -12, 32, 22), 4,
        fill: IconPalette.white, stroke: o);
    line(canvas, const Offset(-10, -2), const Offset(10, -2),
        IconPalette.primary, width: 3);
    line(canvas, const Offset(-8, 5), const Offset(8, 5),
        IconPalette.primary, width: 3);
    canvas.restore();
    circle(canvas, const Offset(160, 92), 7, fill: IconPalette.red, stroke: o);
    circle(
        canvas, const Offset(182, 96), 6, fill: IconPalette.orange, stroke: o);
    circle(
        canvas, const Offset(200, 92), 5, fill: IconPalette.green, stroke: o);
    line(canvas, const Offset(150, 92), const Offset(142, 92), o, width: 2);
    line(canvas, const Offset(172, 101), const Offset(164, 102), o, width: 2);
    shape(canvas, Path()
      ..moveTo(84, 24)
      ..quadraticBezierTo(78, 34, 84, 38)
      ..quadraticBezierTo(90, 34, 84, 24)
      ..close(), fill: IconPalette.lightBlue, stroke: o);
    circle(canvas, const Offset(262, 46), 16,
        fill: IconPalette.yellow, stroke: o);
    shape(canvas, Path()
      ..moveTo(250, 42)
      ..quadraticBezierTo(254, 38, 258, 42), stroke: o, strokeWidth: 2.5);
    circle(canvas, const Offset(270, 42), 2.5, fill: o);
    shape(canvas, Path()
      ..moveTo(256, 52)
      ..quadraticBezierTo(262, 62, 268, 52)
      ..close(), fill: IconPalette.red, stroke: o);
    rr(canvas, const Rect.fromLTWH(286, 18, 6, 18), 3, fill: IconPalette.red);
    circle(canvas, const Offset(289, 44), 3, fill: IconPalette.red);
  }
}
