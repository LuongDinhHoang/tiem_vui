import 'package:flutter/material.dart';

import 'icon_base.dart';

class DenDoiDauPainter extends ItemIconPainter {
  const DenDoiDauPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Đèn đội đầu dây thun đen sọc xanh xám đậm + cụm đèn xám rêu 2 bóng kính trong.
    // Vòng dây sau.
    shape(
      canvas,
      Path()
        ..moveTo(15, 14.5)
        ..quadraticBezierTo(30.5, 6.2, 42.5, 12.0)
        ..quadraticBezierTo(46.0, 15.0, 41.8, 20.8),
      stroke: o,
      strokeWidth: 5.8,
    );
    shape(
      canvas,
      Path()
        ..moveTo(15, 14.5)
        ..quadraticBezierTo(30.5, 6.2, 42.5, 12.0)
        ..quadraticBezierTo(46.0, 15.0, 41.8, 20.8),
      stroke: IconPalette.charcoal,
      strokeWidth: 3.9,
    );
    // Vòng dây trước chạy từ hông phải cụm đèn sang phía sau.
    final frontStrap = Path()
      ..moveTo(22.5, 25.5)
      ..quadraticBezierTo(35, 24.5, 42.5, 30.0)
      ..quadraticBezierTo(44.8, 34.5, 33.5, 37.5)
      ..quadraticBezierTo(20.5, 39.8, 10.5, 33.5);
    shape(canvas, frontStrap, stroke: o, strokeWidth: 7.0);
    shape(canvas, frontStrap, stroke: IconPalette.charcoal, strokeWidth: 4.9);
    // Sọc xanh xám nhẹ trên dây thun.
    shape(
      canvas,
      Path()
        ..moveTo(24.5, 26.0)
        ..quadraticBezierTo(34.5, 25.5, 40.8, 30.4)
        ..quadraticBezierTo(42.2, 33.5, 32.8, 36.6)
        ..quadraticBezierTo(22, 38.4, 13.5, 33.8),
      stroke: IconPalette.teal.withValues(alpha: 0.78),
      strokeWidth: 1.4,
    );
    // Dây nối bên trái cụm đèn.
    shape(
      canvas,
      Path()
        ..moveTo(4.8, 20.5)
        ..quadraticBezierTo(3.0, 24.0, 6.8, 26.5),
      stroke: IconPalette.charcoal,
      strokeWidth: 3.8,
    );
    // Khóa nhựa chỉnh độ rộng dây phía trên.
    rr(canvas, const Rect.fromLTWH(21.5, 10.2, 5.2, 5.8), 1.2,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.1);
    // Thân cụm đèn xám rêu (phóng to nhẹ để 2 mắt đèn rõ nét).
    final housing = Path()
      ..moveTo(5.2, 18.8)
      ..quadraticBezierTo(15.0, 11.4, 26.8, 17.8)
      ..lineTo(26.8, 29.8)
      ..quadraticBezierTo(15.0, 34.4, 6.2, 29.6)
      ..close();
    shape(canvas, housing, fill: IconPalette.olive, stroke: o, strokeWidth: 1.6);
    // Bản lề đen phía dưới.
    rr(canvas, const Rect.fromLTWH(12.2, 27.2, 7.2, 5.4), 1.2,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.1);
    // Vỏ kính trong suốt chứa 2 bóng LED phản quang tròn.
    final lens = Path()
      ..moveTo(6.8, 18.8)
      ..quadraticBezierTo(15.6, 13.8, 24.2, 18.6)
      ..lineTo(22.0, 27.0)
      ..quadraticBezierTo(15.4, 29.4, 8.6, 26.2)
      ..close();
    shape(canvas, lens,
        fill: const Color(0xFFE9EEF0), stroke: o, strokeWidth: 1.3);
    circle(canvas, const Offset(12.1, 22.6), 3.3,
        fill: IconPalette.steel, stroke: o, strokeWidth: 0.9);
    circle(canvas, const Offset(12.1, 22.6), 1.85, fill: IconPalette.pureWhite);
    circle(canvas, const Offset(19.0, 22.8), 3.2,
        fill: IconPalette.steel, stroke: o, strokeWidth: 0.9);
    circle(canvas, const Offset(19.0, 22.8), 1.8, fill: IconPalette.pureWhite);
    // Thanh đen trên đỉnh kính.
    rr(canvas, const Rect.fromLTWH(11.6, 14.8, 7.6, 2.0), 1.0,
        fill: IconPalette.charcoal);
  }
}

class TuiGiuNhietPainter extends ItemIconPainter {
  const TuiGiuNhietPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Túi giữ nhiệt bạc hình chữ nhật, quai nhựa trắng trên đỉnh, mảng đỏ (Nóng) / xanh (Lạnh).
    // Quai xách nhựa trắng.
    shape(
      canvas,
      Path()
        ..moveTo(18.5, 14)
        ..quadraticBezierTo(18.5, 5.5, 24, 5.5)
        ..quadraticBezierTo(29.5, 5.5, 29.5, 14),
      stroke: o,
      strokeWidth: 5.4,
    );
    shape(
      canvas,
      Path()
        ..moveTo(18.5, 14)
        ..quadraticBezierTo(18.5, 5.5, 24, 5.5)
        ..quadraticBezierTo(29.5, 5.5, 29.5, 14),
      stroke: IconPalette.pureWhite,
      strokeWidth: 3.1,
    );
    // Thân túi bạc ép viền.
    rr(canvas, const Rect.fromLTWH(5, 13, 38, 29), 2.0,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.7);
    // Viền ép bạc sáng bên trong.
    rr(canvas, const Rect.fromLTWH(7.2, 15.2, 33.6, 24.6), 1.0,
        fill: const Color(0xFFD7D5CF), stroke: IconPalette.steelDark, strokeWidth: 0.9);
    // Dải tiêu đề trắng trên.
    rr(canvas, const Rect.fromLTWH(8.5, 17.5, 31.0, 3.8), 0.5,
        fill: IconPalette.pureWhite);
    // Mảng đỏ (Hot) bên trái và mảng xanh dương (Cold) bên phải.
    rr(canvas, const Rect.fromLTWH(8.5, 21.5, 15.5, 11.5), 0.4,
        fill: IconPalette.brightRed);
    rr(canvas, const Rect.fromLTWH(24.0, 21.5, 15.5, 11.5), 0.4,
        fill: IconPalette.skyBlue);
    // Nét trắng tượng trưng chữ nóng / lạnh.
    line(canvas, const Offset(11.5, 27.2), const Offset(20.5, 26.8),
        IconPalette.pureWhite,
        width: 2.4);
    line(canvas, const Offset(27.5, 27.0), const Offset(36.5, 27.0),
        IconPalette.navyBlue,
        width: 2.2);
    // Huy hiệu tròn nhỏ ở giữa ngăn cách đỏ/xanh.
    circle(canvas, const Offset(24, 27.3), 2.1,
        fill: IconPalette.steel, stroke: IconPalette.pureWhite, strokeWidth: 0.8);
    // Dải băng lượn sóng màu trắng phía dưới.
    shape(
      canvas,
      Path()
        ..moveTo(8.5, 33.0)
        ..quadraticBezierTo(16, 36.2, 24, 33.2)
        ..quadraticBezierTo(32, 30.2, 39.5, 33.0)
        ..lineTo(39.5, 36.8)
        ..quadraticBezierTo(32, 34.0, 24, 37.0)
        ..quadraticBezierTo(16, 39.4, 8.5, 36.8)
        ..close(),
      fill: IconPalette.pureWhite,
    );
    line(canvas, const Offset(12, 36.0), const Offset(36, 34.5),
        IconPalette.navyBlue.withValues(alpha: 0.7),
        width: 1.0);
  }
}

class NutTaiPainter extends ItemIconPainter {
  const NutTaiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Hai nút tai bọt biển hình trụ ngắn màu vàng tươi + biểu tượng tai có nút vàng bên cạnh.
    // Nút tai 1 (nghiêng nhẹ bên trái).
    canvas.save();
    canvas.translate(13.2, 25.5);
    canvas.rotate(0.28);
    rr(canvas, const Rect.fromLTWH(-5.2, -9.5, 10.4, 19.0), 3.2,
        fill: IconPalette.foamYellow, stroke: o, strokeWidth: 1.5);
    oval(canvas, const Rect.fromLTWH(-5.1, -9.6, 10.2, 4.6),
        fill: const Color(0xFFF6E679), stroke: o);
    _foamDots(canvas, const Offset(0, 1.5));
    canvas.restore();

    // Nút tai 2 (đứng cao bên phải cụm).
    canvas.save();
    canvas.translate(27.0, 19.5);
    canvas.rotate(-0.08);
    rr(canvas, const Rect.fromLTWH(-5.2, -9.5, 10.4, 19.0), 3.2,
        fill: IconPalette.foamYellow, stroke: o, strokeWidth: 1.5);
    oval(canvas, const Rect.fromLTWH(-5.1, -9.6, 10.2, 4.6),
        fill: const Color(0xFFF6E679), stroke: o);
    _foamDots(canvas, const Offset(0, 1.5));
    canvas.restore();

    // Hình chiếc tai nhỏ gọn ở góc phải dưới có nút vàng nhét bên trong (đúng ảnh ghép).
    shape(
      canvas,
      Path()
        ..moveTo(31.5, 31.0)
        ..quadraticBezierTo(34.5, 25.0, 40.5, 27.5)
        ..quadraticBezierTo(44.5, 31.5, 40.5, 38.5)
        ..quadraticBezierTo(37.5, 43.2, 33.8, 41.0),
      fill: IconPalette.redSoft.withValues(alpha: 0.6),
      stroke: o,
      strokeWidth: 1.2,
    );
    shape(
      canvas,
      Path()
        ..moveTo(34.2, 32.0)
        ..quadraticBezierTo(36.8, 28.5, 39.5, 31.0)
        ..quadraticBezierTo(40.5, 34.5, 37.8, 37.2),
      stroke: o,
      strokeWidth: 1.0,
    );
    // Chấm vàng tượng trưng nút tai đã nhét vào tai.
    circle(canvas, const Offset(36.6, 35.4), 2.8,
        fill: IconPalette.foamYellow, stroke: o, strokeWidth: 1.0);
  }

  void _foamDots(Canvas canvas, Offset c) {
    for (final d in const [
      Offset(-2.2, -2.0),
      Offset(1.8, -0.8),
      Offset(-1.5, 2.2),
      Offset(2.1, 3.6),
      Offset(0.0, 5.8),
    ]) {
      circle(canvas, c + d, 0.55, fill: IconPalette.foamYellowDark);
    }
  }
}

class BangKeoHaiMatPainter extends ItemIconPainter {
  const BangKeoHaiMatPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Vỉ đỏ-xám đóng gói cuộn băng keo xốp hai mặt dày màu đen lõi trắng (dáng đứng giống ảnh).
    rr(canvas, const Rect.fromLTWH(11, 3.8, 26, 40.4), 2.8,
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.6);
    // Khe treo vỉ trên đỉnh.
    rr(canvas, const Rect.fromLTWH(19.0, 6.0, 10, 2.5), 1.2,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.0);
    // Dải đen nhãn phía trên + ô vàng thương hiệu (không viết chữ nhãn hiệu).
    rr(canvas, const Rect.fromLTWH(11.6, 10.6, 24.8, 6.8), 0.5,
        fill: IconPalette.charcoal);
    rr(canvas, const Rect.fromLTWH(13.2, 12.0, 13.5, 4.0), 0.8,
        fill: IconPalette.foamYellow);
    // Vùng nền xám phía sau cuộn băng.
    rr(canvas, const Rect.fromLTWH(11.6, 17.4, 24.8, 19.6), 0.5,
        fill: IconPalette.steel);
    // Cuộn băng xốp dày màu đen có vòng lớp đồng tâm + bóng gờ vỉ trong.
    circle(canvas, const Offset(24.5, 27.6), 10.0,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.4);
    ring(canvas, const Rect.fromLTWH(16.6, 19.7, 15.8, 15.8),
        IconPalette.slate,
        width: 0.9);
    ring(canvas, const Rect.fromLTWH(18.5, 21.6, 12.0, 12.0),
        IconPalette.slate,
        width: 0.9);
    // Lõi carton màu trắng rõ nét ở chính giữa.
    circle(canvas, const Offset(24.5, 27.6), 4.8,
        fill: IconPalette.pureWhite, stroke: IconPalette.steelDark, strokeWidth: 1.1);
    // Vạch cắt đầu băng và ánh sáng cong trên hộp nhựa vỉ.
    shape(
      canvas,
      Path()
        ..moveTo(15.2, 22.8)
        ..quadraticBezierTo(18.2, 17.8, 24.8, 17.8),
      stroke: IconPalette.pureWhite.withValues(alpha: 0.65),
      strokeWidth: 1.4,
    );
  }
}

class GangTayPainter extends ItemIconPainter {
  const GangTayPainter();
  @override
  void draw(Canvas canvas) {
    // Đôi găng tay phủ cao su vàng + cổ vải kem dày phía dưới (đúng ảnh thực tế).
    _drawGlove(canvas, centerX: 15.0, tilt: -0.07, mirror: false);
    _drawGlove(canvas, centerX: 33.0, tilt: 0.06, mirror: true);
  }

  void _drawGlove(Canvas canvas,
      {required double centerX, required double tilt, required bool mirror}) {
    const o = IconPalette.outline;
    canvas.save();
    canvas.translate(centerX, 24);
    canvas.rotate(tilt);
    if (mirror) canvas.scale(-1, 1);

    // 4 ngón tay vàng tròn dày + ngón cái xoè rõ ra ngoài.
    canvas.save();
    canvas.translate(-8.6, 0.2);
    canvas.rotate(-0.42);
    rr(canvas, const Rect.fromLTWH(-2.2, -7.2, 4.4, 9.6), 2.1,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.3);
    canvas.restore();
    rr(canvas, const Rect.fromLTWH(-6.4, -14.2, 4.0, 13.0), 2.0,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.3);
    rr(canvas, const Rect.fromLTWH(-2.4, -16.2, 4.2, 15.0), 2.0,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.3);
    rr(canvas, const Rect.fromLTWH(1.8, -14.8, 4.0, 13.6), 2.0,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.3);
    rr(canvas, const Rect.fromLTWH(5.6, -11.5, 3.6, 10.5), 1.8,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.3);
    // Lòng bàn tay phủ cao su vàng.
    rr(canvas, const Rect.fromLTWH(-7.4, -4.5, 16.4, 11.5), 3.2,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.4);
    // Cổ vải thô màu kem nối gợn sóng từ cao su vàng xuống dưới.
    final cuff = Path()
      ..moveTo(-7.2, 4.2)
      ..quadraticBezierTo(-2.5, 2.0, 1.5, 5.2)
      ..quadraticBezierTo(5.8, 2.4, 8.8, 5.2)
      ..lineTo(9.4, 17.5)
      ..lineTo(-8.2, 17.5)
      ..close();
    shape(canvas, cuff, fill: IconPalette.beige, stroke: o, strokeWidth: 1.5);
    // Vài nét nếp vải ở cổ găng.
    line(canvas, const Offset(-3.5, 8.0), const Offset(-4.2, 16.0),
        IconPalette.brown.withValues(alpha: 0.45),
        width: 1.0);
    line(canvas, const Offset(3.5, 8.2), const Offset(4.4, 16.0),
        IconPalette.brown.withValues(alpha: 0.45),
        width: 1.0);
    canvas.restore();
  }
}

class DayThunPainter extends ItemIconPainter {
  const DayThunPainter();
  @override
  void draw(Canvas canvas) {
    // Nắm 4–5 dây thun mảnh màu vàng cam đất đan xen tự nhiên.
    _band(canvas, 17.5, 16.5, 15.0, 21.0, -0.35);
    _band(canvas, 28.0, 19.0, 18.0, 14.5, 0.42);
    _band(canvas, 33.5, 29.0, 13.0, 19.5, -0.25);
    _band(canvas, 18.5, 30.5, 19.5, 15.5, 0.22);
    _band(canvas, 23.0, 24.5, 16.0, 12.0, -0.58);
  }

  void _band(
      Canvas canvas, double cx, double cy, double w, double h, double rot) {
    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(rot);
    final rect = Rect.fromCenter(center: Offset.zero, width: w, height: h);
    // Viền bóng nâu nhẹ cho từng sợi để chỗ chồng chéo tách bạch.
    ring(canvas, rect, IconPalette.rubberTanDark, width: 3.1);
    ring(canvas, rect, IconPalette.rubberTan, width: 1.7);
    canvas.restore();
  }
}
