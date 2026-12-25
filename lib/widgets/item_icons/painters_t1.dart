import 'package:flutter/material.dart';

import 'icon_base.dart';

class DenDoiDauPainter extends ItemIconPainter {
  const DenDoiDauPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(7, 24)
      ..quadraticBezierTo(24, 2, 41, 24),
        stroke: IconPalette.brown, strokeWidth: 5);
    circle(canvas, const Offset(24, 15), 7,
        fill: IconPalette.yellow, stroke: o);
    circle(canvas, const Offset(24, 15), 3, fill: IconPalette.white);
    shape(canvas, Path()
      ..moveTo(16, 8)
      ..lineTo(12, 3)
      ..moveTo(32, 8)
      ..lineTo(36, 3), stroke: IconPalette.orange, strokeWidth: 2.5);
  }
}

class TuiGiuNhietPainter extends ItemIconPainter {
  const TuiGiuNhietPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(10, 16, 28, 26), 6,
        fill: IconPalette.silver, stroke: o);
    rr(canvas, const Rect.fromLTWH(8, 10, 32, 10), 4,
        fill: IconPalette.teal, stroke: o);
    for (var x = 12.0; x < 36; x += 4) {
      line(canvas, Offset(x, 15), Offset(x + 2, 15), IconPalette.white);
    }
    shape(canvas, Path()
      ..moveTo(19, 5)
      ..quadraticBezierTo(21, 3, 19, 1)
      ..moveTo(24, 5)
      ..quadraticBezierTo(26, 3, 24, 1)
      ..moveTo(29, 5)
      ..quadraticBezierTo(31, 3, 29, 1),
        stroke: IconPalette.orange);
  }
}

class NutTaiPainter extends ItemIconPainter {
  const NutTaiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    circle(canvas, const Offset(16, 12), 4.5,
        fill: IconPalette.orange, stroke: o);
    rr(canvas, const Rect.fromLTWH(12.5, 14, 7, 18), 3.5,
        fill: IconPalette.orange, stroke: o);
    circle(canvas, const Offset(32, 12), 4.5,
        fill: IconPalette.orange, stroke: o);
    rr(canvas, const Rect.fromLTWH(28.5, 14, 7, 18), 3.5,
        fill: IconPalette.orange, stroke: o);
    shape(canvas, Path()
      ..moveTo(40, 20)
      ..quadraticBezierTo(44, 24, 40, 28), stroke: o);
    line(canvas, const Offset(37, 21), const Offset(43, 27),
        IconPalette.red, width: 2.5);
  }
}

class BangKeoHaiMatPainter extends ItemIconPainter {
  const BangKeoHaiMatPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    circle(canvas, const Offset(24, 24), 12,
        fill: IconPalette.redSoft, stroke: o);
    circle(canvas, const Offset(24, 24), 5,
        fill: IconPalette.white, stroke: o);
    shape(canvas, Path()
      ..moveTo(33, 33)
      ..lineTo(43, 43)
      ..lineTo(46, 40)
      ..lineTo(36, 30)
      ..close(), fill: IconPalette.redSoft, stroke: o);
    line(canvas, const Offset(36, 36), const Offset(41, 31),
        IconPalette.white, width: 1.5);
    line(canvas, const Offset(39, 39), const Offset(44, 34),
        IconPalette.white, width: 1.5);
  }
}

class GangTayPainter extends ItemIconPainter {
  const GangTayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(16, 8, 5, 12), 2.5,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(21.5, 6, 5, 14), 2.5,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(27, 8, 5, 12), 2.5,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(15, 18, 18, 16), 5,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(9, 16, 7, 11), 3.5,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(14, 34, 20, 8), 3,
        fill: IconPalette.white, stroke: o);
  }
}

class DayThunPainter extends ItemIconPainter {
  const DayThunPainter();
  @override
  void draw(Canvas canvas) {
    ring(canvas, const Rect.fromLTWH(5, 11, 38, 27), IconPalette.pink,
        width: 5);
    ring(canvas, const Rect.fromLTWH(15, 18, 22, 16), IconPalette.yellow,
        width: 4);
  }
}