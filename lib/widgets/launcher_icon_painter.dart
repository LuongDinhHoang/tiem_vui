import 'package:flutter/material.dart';

import 'banners/scene_painters.dart';
import 'item_icons/icon_base.dart';

class LauncherIconPainter extends CustomPainter {
  const LauncherIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 320, size.height / 320);
    const o = IconPalette.outline;
    rr(canvas, const Rect.fromLTWH(0, 0, 320, 320), 0,
        fill: IconPalette.cream);
    drawAwning(canvas, const Rect.fromLTWH(0, 10, 320, 78), scallop: 22);
    rr(canvas, const Rect.fromLTWH(40, 210, 240, 100), 18,
        fill: IconPalette.wood, stroke: o, strokeWidth: 3);
    rr(canvas, const Rect.fromLTWH(70, 130, 55, 80), 16,
        fill: IconPalette.teal, stroke: o, strokeWidth: 3);
    rr(canvas, const Rect.fromLTWH(80, 118, 35, 16), 4,
        fill: IconPalette.wood, stroke: o, strokeWidth: 3);
    rr(canvas, const Rect.fromLTWH(135, 142, 55, 68), 10,
        fill: IconPalette.orange, stroke: o, strokeWidth: 3);
    line(canvas, const Offset(162.5, 142), const Offset(162.5, 210),
        IconPalette.white, width: 4);
    rr(canvas, const Rect.fromLTWH(200, 138, 42, 72), 14,
        fill: IconPalette.lightBlue, stroke: o, strokeWidth: 3);
    rr(canvas, const Rect.fromLTWH(211, 122, 20, 20), 5,
        fill: IconPalette.deepBlue, stroke: o, strokeWidth: 3);
  }

  @override
  bool shouldRepaint(covariant LauncherIconPainter oldDelegate) => false;
}
