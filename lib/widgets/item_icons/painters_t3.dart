import 'package:flutter/material.dart';

import 'icon_base.dart';

class BuaNhoPainter extends ItemIconPainter {
  const BuaNhoPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(9, 8, 27, 11), 3,
        fill: IconPalette.silver, stroke: o);
    rr(canvas, const Rect.fromLTWH(19, 19, 10, 23), 3,
        fill: IconPalette.brown, stroke: o);
    line(canvas, const Offset(21, 24), const Offset(21, 36), o, width: 1.2);
    line(canvas, const Offset(25, 24), const Offset(25, 36), o, width: 1.2);
  }
}

class TuaVitPainter extends ItemIconPainter {
  const TuaVitPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(9, 7, 30, 13), 5,
        fill: IconPalette.red, stroke: o);
    line(canvas, const Offset(15, 9), const Offset(15, 18),
        IconPalette.white, width: 1.5);
    line(canvas, const Offset(20, 9), const Offset(20, 18),
        IconPalette.white, width: 1.5);
    line(canvas, const Offset(28, 9), const Offset(28, 18),
        IconPalette.white, width: 1.5);
    line(canvas, const Offset(33, 9), const Offset(33, 18),
        IconPalette.white, width: 1.5);
    rr(canvas, const Rect.fromLTWH(20.5, 20, 7, 16), 1.5,
        fill: IconPalette.silver, stroke: o);
    shape(canvas, Path()
      ..moveTo(19, 36)
      ..lineTo(29, 36)
      ..lineTo(27, 42)
      ..lineTo(21, 42)
      ..close(), fill: IconPalette.silver, stroke: o);
  }
}

class NenPainter extends ItemIconPainter {
  const NenPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(17, 16, 14, 26), 3,
        fill: IconPalette.cream, stroke: o);
    shape(canvas, Path()
      ..moveTo(19, 20)
      ..quadraticBezierTo(15, 26, 19, 30), stroke: o, strokeWidth: 1.5);
    line(canvas, const Offset(24, 16), const Offset(24, 11), o);
    shape(canvas, Path()
      ..moveTo(24, 2)
      ..quadraticBezierTo(29, 7, 24, 11)
      ..quadraticBezierTo(19, 7, 24, 2)
      ..close(), fill: IconPalette.orange, stroke: o);
    shape(canvas, Path()
      ..moveTo(24, 6)
      ..quadraticBezierTo(26.5, 8.5, 24, 10.5)
      ..quadraticBezierTo(21.5, 8.5, 24, 6)
      ..close(), fill: IconPalette.yellow);
  }
}

class HopQuetPainter extends ItemIconPainter {
  const HopQuetPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(7, 15, 33, 22), 3,
        fill: IconPalette.brown, stroke: o);
    rr(canvas, const Rect.fromLTWH(7, 15, 33, 7), 2,
        fill: IconPalette.darkBrown);
    line(canvas, const Offset(7, 22), const Offset(40, 22), o, width: 1.5);
    line(canvas, const Offset(24, 28), const Offset(37, 11),
        IconPalette.wood, width: 3);
    circle(canvas, const Offset(38.5, 9.5), 3.5,
        fill: IconPalette.red, stroke: o);
  }
}

class ThuongDayPainter extends ItemIconPainter {
  const ThuongDayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    circle(canvas, const Offset(21, 24), 12,
        fill: IconPalette.yellow, stroke: o);
    circle(canvas, const Offset(21, 24), 4.5,
        fill: IconPalette.silver, stroke: o);
    rr(canvas, const Rect.fromLTWH(32, 21.5, 13, 5), 1,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(43, 19.5, 4, 9), 1,
        fill: IconPalette.silver, stroke: o);
    line(canvas, const Offset(35, 24), const Offset(42, 24), o, width: 1);
    line(canvas, const Offset(38, 22.5), const Offset(38, 25.5), o,
        width: 1);
  }
}

class BinhXitPainter extends ItemIconPainter {
  const BinhXitPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(13, 19, 23, 24), 6,
        fill: IconPalette.lightBlue, stroke: o);
    rr(canvas, const Rect.fromLTWH(19, 13, 11, 7), 2,
        fill: IconPalette.blue, stroke: o);
    rr(canvas, const Rect.fromLTWH(25, 5, 12, 8), 2,
        fill: IconPalette.deepBlue, stroke: o);
    shape(canvas, Path()
      ..moveTo(27, 13)
      ..quadraticBezierTo(22, 16, 25, 19), stroke: o);
    circle(canvas, const Offset(42, 7), 1.3, fill: IconPalette.blue);
    circle(canvas, const Offset(45, 10), 1.3, fill: IconPalette.blue);
    circle(canvas, const Offset(43, 13), 1.3, fill: IconPalette.blue);
    line(canvas, const Offset(15, 30), const Offset(34, 30),
        IconPalette.white);
  }
}