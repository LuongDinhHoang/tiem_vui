import 'package:flutter/material.dart';

import 'icon_base.dart';

class AoMuaPainter extends ItemIconPainter {
  const AoMuaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // sleeves
    rr(canvas, const Rect.fromLTWH(5, 22, 11, 8), 4,
        fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(32, 22, 11, 8), 4,
        fill: IconPalette.yellow, stroke: o);
    // body
    shape(canvas, Path()
      ..moveTo(16, 18)
      ..lineTo(32, 18)
      ..lineTo(34, 42)
      ..lineTo(14, 42)
      ..close(), fill: IconPalette.yellow, stroke: o);
    // hood
    shape(canvas, Path()
      ..moveTo(15, 20)
      ..quadraticBezierTo(15, 5, 24, 5)
      ..quadraticBezierTo(33, 5, 33, 20)
      ..quadraticBezierTo(28, 23, 24, 23)
      ..quadraticBezierTo(20, 23, 15, 20)
      ..close(), fill: IconPalette.yellow, stroke: o);
    // zip + buttons
    line(canvas, const Offset(24, 24), const Offset(24, 42), o, width: 1.5);
    circle(canvas, const Offset(27, 28), 1.2, fill: o);
    circle(canvas, const Offset(27, 34), 1.2, fill: o);
  }
}

class OCheMuaPainter extends ItemIconPainter {
  const OCheMuaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(5, 25)
      ..quadraticBezierTo(24, 3, 43, 25)
      ..quadraticBezierTo(36.5, 20, 31, 25)
      ..quadraticBezierTo(24.5, 20, 18, 25)
      ..quadraticBezierTo(11.5, 20, 5, 25)
      ..close(), fill: IconPalette.red, stroke: o);
    shape(canvas, Path()
      ..moveTo(24, 25)
      ..lineTo(24, 40)
      ..quadraticBezierTo(24, 46, 18, 44), stroke: o, strokeWidth: 2.5);
    circle(canvas, const Offset(24, 5), 1.6, fill: o);
  }
}

class UngCaoSuPainter extends ItemIconPainter {
  const UngCaoSuPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(17, 7)
      ..lineTo(31, 7)
      ..lineTo(31, 26)
      ..lineTo(40, 32)
      ..lineTo(40, 36)
      ..lineTo(10, 36)
      ..lineTo(10, 32)
      ..lineTo(17, 26)
      ..close(), fill: IconPalette.yellow, stroke: o);
    rr(canvas, const Rect.fromLTWH(9, 35, 32, 5), 2,
        fill: IconPalette.brown, stroke: o);
  }
}

class TuiZipPainter extends ItemIconPainter {
  const TuiZipPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(7, 10, 34, 30), 6,
        fill: IconPalette.lightBlue, stroke: o);
    for (var x = 10.0; x < 34; x += 4) {
      line(canvas, Offset(x, 16), Offset(x + 2, 16), IconPalette.white);
    }
    rr(canvas, const Rect.fromLTWH(33, 13.5, 6, 6), 2,
        fill: IconPalette.deepBlue, stroke: o);
    circle(canvas, const Offset(24, 30), 5,
        fill: IconPalette.white, stroke: o);
    circle(canvas, const Offset(24, 30), 1.6, fill: IconPalette.deepBlue);
  }
}

class DenPinPainter extends ItemIconPainter {
  const DenPinPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(14, 13)
      ..lineTo(8, 6)
      ..moveTo(24, 11)
      ..lineTo(24, 3)
      ..moveTo(34, 13)
      ..lineTo(40, 6), stroke: IconPalette.orange, strokeWidth: 2.5);
    shape(canvas, Path()
      ..moveTo(12, 14)
      ..lineTo(36, 14)
      ..lineTo(31, 22)
      ..lineTo(17, 22)
      ..close(), fill: IconPalette.silver, stroke: o);
    rr(canvas, const Rect.fromLTWH(17, 22, 14, 18), 3,
        fill: IconPalette.blue, stroke: o);
    circle(canvas, const Offset(24, 28), 2, fill: o);
  }
}

class PinTieuPainter extends ItemIconPainter {
  const PinTieuPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(14, 8, 20, 32), 4,
        fill: IconPalette.green, stroke: o);
    rr(canvas, const Rect.fromLTWH(20, 4, 8, 5), 1.5,
        fill: IconPalette.silver, stroke: o);
    shape(canvas, Path()
      ..moveTo(26, 16)
      ..lineTo(20, 26)
      ..lineTo(24, 26)
      ..lineTo(22, 34)
      ..lineTo(28, 23)
      ..lineTo(24, 23)
      ..close(), fill: IconPalette.yellow);
  }
}

class DaoRocGiayPainter extends ItemIconPainter {
  const DaoRocGiayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(15, 22)
      ..lineTo(15, 7)
      ..lineTo(25, 22)
      ..close(), fill: IconPalette.silver, stroke: o);
    line(canvas, const Offset(17, 12), const Offset(21, 19), o, width: 1.2);
    rr(canvas, const Rect.fromLTWH(10, 22, 28, 14), 4,
        fill: IconPalette.orange, stroke: o);
    rr(canvas, const Rect.fromLTWH(14, 25, 8, 4), 1.5,
        fill: IconPalette.deepOrange);
  }
}

class BangKeoTrongPainter extends ItemIconPainter {
  const BangKeoTrongPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    circle(canvas, const Offset(22, 20), 12,
        fill: IconPalette.amber, stroke: o);
    circle(canvas, const Offset(22, 20), 5,
        fill: IconPalette.white, stroke: o);
    shape(canvas, Path()
      ..moveTo(28, 30)
      ..lineTo(38, 40)
      ..lineTo(42, 36)
      ..lineTo(32, 26)
      ..close(), fill: IconPalette.amber, stroke: o);
  }
}

class KhanMicrofiberPainter extends ItemIconPainter {
  const KhanMicrofiberPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(8, 14, 32, 22), 8,
        fill: IconPalette.teal, stroke: o);
    line(canvas, const Offset(16, 14), const Offset(16, 36),
        IconPalette.white);
    line(canvas, const Offset(24, 14), const Offset(24, 36),
        IconPalette.white);
    line(canvas, const Offset(32, 14), const Offset(32, 36),
        IconPalette.white);
    shape(canvas, Path()
      ..moveTo(39, 4)
      ..lineTo(41, 9)
      ..lineTo(46, 11)
      ..lineTo(41, 13)
      ..lineTo(39, 18)
      ..lineTo(37, 13)
      ..lineTo(32, 11)
      ..lineTo(37, 9)
      ..close(), fill: IconPalette.yellow);
  }
}

class HopKinhPainter extends ItemIconPainter {
  const HopKinhPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(8, 17, 32, 23), 5,
        fill: IconPalette.mint, stroke: o);
    rr(canvas, const Rect.fromLTWH(6, 10, 36, 9), 4,
        fill: IconPalette.green, stroke: o);
    rr(canvas, const Rect.fromLTWH(4, 17, 5, 8), 2,
        fill: IconPalette.green, stroke: o);
    rr(canvas, const Rect.fromLTWH(39, 17, 5, 8), 2,
        fill: IconPalette.green, stroke: o);
    shape(canvas, Path()
      ..moveTo(18, 10)
      ..quadraticBezierTo(24, 5, 30, 10), stroke: o);
  }
}

class TuiVaiPainter extends ItemIconPainter {
  const TuiVaiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    shape(canvas, Path()
      ..moveTo(13, 16)
      ..lineTo(35, 16)
      ..lineTo(39, 42)
      ..lineTo(9, 42)
      ..close(), fill: IconPalette.beige, stroke: o);
    shape(canvas, Path()
      ..moveTo(16, 16)
      ..quadraticBezierTo(20, 5, 24, 16), stroke: o, strokeWidth: 2.5);
    shape(canvas, Path()
      ..moveTo(24, 16)
      ..quadraticBezierTo(28, 5, 32, 16), stroke: o, strokeWidth: 2.5);
    line(canvas, const Offset(11, 30), const Offset(37, 30),
        IconPalette.brown);
  }
}

class KepTuiPainter extends ItemIconPainter {
  const KepTuiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(10, 17, 28, 7), 3.5,
        fill: IconPalette.pink, stroke: o);
    rr(canvas, const Rect.fromLTWH(10, 26, 28, 7), 3.5,
        fill: IconPalette.pink, stroke: o);
    shape(canvas, Path()
      ..moveTo(10, 20.5)
      ..lineTo(4, 25)
      ..lineTo(10, 29.5), stroke: o);
    circle(canvas, const Offset(24, 25), 3.5,
        fill: IconPalette.silver, stroke: o);
    line(canvas, const Offset(24, 13), const Offset(24, 17), o);
  }
}