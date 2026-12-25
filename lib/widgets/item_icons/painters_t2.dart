import 'package:flutter/material.dart';

import 'icon_base.dart';

class KeoDanGiayPainter extends ItemIconPainter {
  const KeoDanGiayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(17, 15, 14, 27), 3,
        fill: IconPalette.purple, stroke: o);
    rr(canvas, const Rect.fromLTWH(15, 6, 18, 10), 3,
        fill: IconPalette.deepPurple, stroke: o);
    rr(canvas, const Rect.fromLTWH(17, 22, 14, 8), 1,
        fill: IconPalette.white);
    line(canvas, const Offset(20, 40), const Offset(28, 40), o, width: 1.5);
  }
}

class KeoNhoPainter extends ItemIconPainter {
  const KeoNhoPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(9, 7)
      ..lineTo(26, 20)
      ..lineTo(22, 25)
      ..close(), fill: IconPalette.silver, stroke: o);
    shape(canvas, Path()
      ..moveTo(39, 7)
      ..lineTo(22, 20)
      ..lineTo(26, 25)
      ..close(), fill: IconPalette.silver, stroke: o);
    circle(canvas, const Offset(24, 22.5), 2.5, fill: o);
    line(canvas, const Offset(24, 22.5), const Offset(19, 29),
        IconPalette.silver, width: 3);
    line(canvas, const Offset(24, 22.5), const Offset(29, 29),
        IconPalette.silver, width: 3);
    ring(canvas, const Rect.fromLTWH(11.5, 28.5, 11, 11), IconPalette.red);
    ring(canvas, const Rect.fromLTWH(25.5, 28.5, 11, 11), IconPalette.red);
  }
}

class MuRongVanhPainter extends ItemIconPainter {
  const MuRongVanhPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(12, 30)
      ..quadraticBezierTo(24, 6, 36, 30)
      ..close(), fill: IconPalette.straw, stroke: o);
    rr(canvas, const Rect.fromLTWH(13.5, 24, 21, 5), 2,
        fill: IconPalette.orange);
    oval(canvas, const Rect.fromLTWH(6, 26, 36, 11),
        fill: IconPalette.straw, stroke: o);
  }
}

class BinhNuocPainter extends ItemIconPainter {
  const BinhNuocPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(19, 4, 10, 6), 2,
        fill: IconPalette.deepBlue, stroke: o);
    rr(canvas, const Rect.fromLTWH(21, 9, 6, 4), 1,
        fill: IconPalette.blue, stroke: o);
    rr(canvas, const Rect.fromLTWH(13, 13, 22, 30), 7,
        fill: IconPalette.lightBlue, stroke: o);
    rr(canvas, const Rect.fromLTWH(15, 24, 18, 17), 5,
        fill: IconPalette.blue);
    shape(canvas, Path()
      ..moveTo(15, 26)
      ..quadraticBezierTo(19, 23, 24, 26)
      ..quadraticBezierTo(29, 29, 33, 26),
        stroke: IconPalette.white);
  }
}

class KhanUotPainter extends ItemIconPainter {
  const KhanUotPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(7, 13, 33, 26), 5,
        fill: IconPalette.mint, stroke: o);
    rr(canvas, const Rect.fromLTWH(9, 9, 29, 9), 3,
        fill: IconPalette.green, stroke: o);
    shape(canvas, Path()
      ..moveTo(40, 24)
      ..lineTo(46, 26)
      ..lineTo(45, 32)
      ..lineTo(39, 30)
      ..close(), fill: IconPalette.white, stroke: o);
    line(canvas, const Offset(40, 26), const Offset(45, 28),
        IconPalette.teal, width: 1.5);
  }
}

class TamBongHaiPainter extends ItemIconPainter {
  const TamBongHaiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(8, 18, 32, 18), 6,
        fill: IconPalette.spongeYellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(8, 29, 32, 7), 4,
        fill: IconPalette.spongeDark);
    circle(canvas, const Offset(15, 24), 1.6, fill: IconPalette.spongeDark);
    circle(canvas, const Offset(23, 26), 1.6, fill: IconPalette.spongeDark);
    circle(canvas, const Offset(31, 23), 1.6, fill: IconPalette.spongeDark);
    ring(canvas, const Rect.fromLTWH(11, 8, 6, 6), IconPalette.white,
        width: 1.5);
    ring(canvas, const Rect.fromLTWH(20, 4, 8, 8), IconPalette.white,
        width: 1.5);
    ring(canvas, const Rect.fromLTWH(31, 8, 6, 6), IconPalette.white,
        width: 1.5);
  }
}