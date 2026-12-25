import 'package:flutter/material.dart';

import '../item_icons/icon_base.dart';

/// Bà cụ bán tạp hóa hiền từ, tay phe phẩy quạt mo — vẽ trong hệ 320 rộng.
/// Dùng chung cho dialog Mở cửa và tranh quầy ở màn home.
void drawOldLady(Canvas canvas) {
  const o = IconPalette.outline;
  const skin = Color(0xFFE9C7A0);
  const skinShade = Color(0xFFD8AF87);
  const hair = Color(0xFFD9D3C6);
  const hairLine = Color(0xFFB7AE9B);
  const aoBa = Color(0xFFA9743F);
  const aoBaTrim = Color(0xFFC79A5E);
  const leaf = Color(0xFFCCB77F);
  const leafVein = Color(0xFF9C8656);
  const blush = Color(0xFFE7A9A0);

  // Thân áo bà ba
  shape(
      canvas,
      Path()
        ..moveTo(96, 240)
        ..lineTo(110, 152)
        ..quadraticBezierTo(160, 132, 210, 152)
        ..lineTo(224, 240)
        ..close(),
      fill: aoBa,
      stroke: o);
  // Cổ áo chữ V + nẹp giữa
  shape(
      canvas,
      Path()
        ..moveTo(144, 138)
        ..lineTo(160, 170)
        ..lineTo(176, 138),
      stroke: aoBaTrim,
      strokeWidth: 4);
  line(canvas, const Offset(160, 170), const Offset(160, 240), aoBaTrim,
      width: 3);
  // Khuy cài
  circle(canvas, const Offset(160, 186), 2.5, fill: aoBaTrim);
  circle(canvas, const Offset(160, 208), 2.5, fill: aoBaTrim);

  // Cổ
  rr(canvas, const Rect.fromLTWH(148, 116, 24, 26), 8,
      fill: skinShade, stroke: o);
  // Đầu
  circle(canvas, const Offset(160, 78), 42, fill: skin, stroke: o);
  // Tóc + búi tóc sau
  shape(
      canvas,
      Path()
        ..moveTo(120, 70)
        ..quadraticBezierTo(122, 26, 160, 26)
        ..quadraticBezierTo(198, 26, 200, 70)
        ..quadraticBezierTo(184, 46, 160, 44)
        ..quadraticBezierTo(136, 46, 120, 70)
        ..close(),
      fill: hair,
      stroke: o);
  circle(canvas, const Offset(160, 24), 16, fill: hair, stroke: o);
  line(canvas, const Offset(152, 22), const Offset(168, 22), hairLine,
      width: 1.5);

  // Mắt cười (cung cong)
  shape(
      canvas,
      Path()
        ..moveTo(138, 78)
        ..quadraticBezierTo(146, 70, 154, 78),
      stroke: o,
      strokeWidth: 2.5);
  shape(
      canvas,
      Path()
        ..moveTo(166, 78)
        ..quadraticBezierTo(174, 70, 182, 78),
      stroke: o,
      strokeWidth: 2.5);
  // Kính tròn gọng đồng
  circle(canvas, const Offset(146, 78), 13, stroke: o, strokeWidth: 2);
  circle(canvas, const Offset(174, 78), 13, stroke: o, strokeWidth: 2);
  line(canvas, const Offset(159, 78), const Offset(161, 78), o, width: 2);

  // Má hồng
  circle(canvas, const Offset(134, 96), 6,
      fill: blush.withValues(alpha: 0.7));
  circle(canvas, const Offset(186, 96), 6,
      fill: blush.withValues(alpha: 0.7));
  // Miệng cười hiền
  shape(
      canvas,
      Path()
        ..moveTo(148, 100)
        ..quadraticBezierTo(160, 112, 172, 100),
      stroke: o,
      strokeWidth: 2.5);
  // Nếp nhăn
  line(canvas, const Offset(130, 90), const Offset(136, 94), skinShade,
      width: 1.5);
  line(canvas, const Offset(190, 90), const Offset(184, 94), skinShade,
      width: 1.5);

  // Cánh tay cầm quạt
  line(canvas, const Offset(96, 210), const Offset(120, 168), aoBa, width: 13);
  line(canvas, const Offset(206, 208), const Offset(232, 156), aoBa, width: 13);
  // Bàn tay
  circle(canvas, const Offset(232, 152), 9, fill: skin, stroke: o);

  // Quạt mo (lá hình tim + cán)
  canvas.save();
  canvas.translate(244, 118);
  canvas.rotate(0.32);
  line(canvas, const Offset(0, 30), const Offset(0, 54), IconPalette.wood,
      width: 5);
  shape(
      canvas,
      Path()
        ..moveTo(0, -36)
        ..quadraticBezierTo(32, -32, 28, 6)
        ..quadraticBezierTo(22, 26, 0, 34)
        ..quadraticBezierTo(-22, 26, -28, 6)
        ..quadraticBezierTo(-32, -32, 0, -36)
        ..close(),
      fill: leaf,
      stroke: o);
  line(canvas, const Offset(0, -26), const Offset(0, 18), leafVein, width: 1.5);
  canvas.restore();

  // Vệt phe phẩy
  shape(
      canvas,
      Path()
        ..moveTo(272, 86)
        ..quadraticBezierTo(288, 104, 272, 122),
      stroke: o,
      strokeWidth: 2);
  shape(
      canvas,
      Path()
        ..moveTo(284, 80)
        ..quadraticBezierTo(302, 104, 284, 128),
      stroke: o,
      strokeWidth: 2);
}

class OldLadyPainter extends CustomPainter {
  const OldLadyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 320, size.width / 320);
    drawOldLady(canvas);
  }

  @override
  bool shouldRepaint(covariant OldLadyPainter oldDelegate) => false;
}
