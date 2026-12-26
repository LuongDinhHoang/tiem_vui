import 'package:flutter/material.dart';

import 'icon_base.dart';

class AoMuaPainter extends ItemIconPainter {
  const AoMuaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Áo mưa cánh dơi/choàng vàng rộng, mũ liền trên cổ, dây rút và cúc trắng.
    final cape = Path()
      ..moveTo(16, 12)
      ..quadraticBezierTo(11, 14, 9, 22)
      ..lineTo(5, 39)
      ..quadraticBezierTo(24, 45, 43, 39)
      ..lineTo(39, 22)
      ..quadraticBezierTo(37, 14, 32, 12)
      ..close();
    shape(canvas, cape, fill: IconPalette.rainYellow);
    // Nếp vải đổ nhẹ tạo độ bồng cánh dơi.
    shape(
      canvas,
      Path()
        ..moveTo(17, 18)
        ..quadraticBezierTo(15, 29, 13, 41)
        ..lineTo(5, 39)
        ..lineTo(9, 22)
        ..quadraticBezierTo(11, 14, 16, 12)
        ..close(),
      fill: IconPalette.rainYellowDark.withValues(alpha: 0.32),
    );
    shape(
      canvas,
      Path()
        ..moveTo(31, 18)
        ..quadraticBezierTo(33, 29, 35, 41)
        ..lineTo(43, 39)
        ..lineTo(39, 22)
        ..quadraticBezierTo(37, 14, 32, 12)
        ..close(),
      fill: IconPalette.rainYellowDark.withValues(alpha: 0.25),
    );
    shape(canvas, cape, stroke: o, strokeWidth: 1.7);
    // Mũ liền phía sau cổ.
    shape(
      canvas,
      Path()
        ..moveTo(16, 13)
        ..quadraticBezierTo(16, 4.5, 24, 4.5)
        ..quadraticBezierTo(32, 4.5, 32, 13)
        ..quadraticBezierTo(28, 15.5, 24, 15.5)
        ..quadraticBezierTo(20, 15.5, 16, 13)
        ..close(),
      fill: IconPalette.rainYellow,
      stroke: o,
      strokeWidth: 1.6,
    );
    // Cổ áo chữ V gập nhẹ + cúc bấm trắng + 2 dây rút có nút tròn.
    shape(
      canvas,
      Path()
        ..moveTo(18, 12.5)
        ..lineTo(24, 20)
        ..lineTo(30, 12.5),
      fill: IconPalette.rainYellowDark.withValues(alpha: 0.45),
      stroke: o,
      strokeWidth: 1.3,
    );
    circle(canvas, const Offset(27.5, 14.3), 1.3,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 0.8);
    line(canvas, const Offset(15.5, 13), const Offset(15.5, 20), o,
        width: 1.0);
    line(canvas, const Offset(32.5, 13), const Offset(32.5, 20), o,
        width: 1.0);
    circle(canvas, const Offset(15.5, 20.6), 1.3,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 0.9);
    circle(canvas, const Offset(32.5, 20.6), 1.3,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 0.9);
    // Nếp gấp nhẹ ở thân trước.
    line(canvas, const Offset(24, 20), const Offset(24.8, 39.5),
        IconPalette.rainYellowDark,
        width: 1.2);
  }
}

class OCheMuaPainter extends ItemIconPainter {
  const OCheMuaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Bao đựng ô họa tiết giọt mưa nằm bên trái (đúng bố cục ảnh thực tế).
    canvas.save();
    canvas.translate(12, 24);
    canvas.rotate(-0.18);
    final pouch = Path()
      ..moveTo(-5, -11)
      ..quadraticBezierTo(0, -16, 5, -11)
      ..lineTo(5.8, 14)
      ..lineTo(-5.8, 14)
      ..close();
    shape(canvas, pouch, fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.6);
    _rainDrop(canvas, const Offset(-2.2, -5.5), 1.9, IconPalette.royalBlue);
    _rainDrop(canvas, const Offset(2.3, -2.5), 1.7, IconPalette.skyBlue);
    _rainDrop(canvas, const Offset(-2.0, 2.5), 1.8, IconPalette.vividOrange);
    _rainDrop(canvas, const Offset(2.2, 6.2), 1.9, IconPalette.royalBlue);
    _rainDrop(canvas, const Offset(-2.0, 10.0), 1.6, IconPalette.brightRed);
    canvas.restore();

    // Ô gấp gọn nằm nghiêng bên phải + tay cầm đen + dây đeo cổ tay.
    canvas.save();
    canvas.translate(29, 23);
    canvas.rotate(-0.56);
    // Dây đeo cổ tay vòng ra phía đáy tay cầm.
    shape(
      canvas,
      Path()
        ..moveTo(-1.2, 13)
        ..quadraticBezierTo(-3.5, 22, 0.5, 23)
        ..quadraticBezierTo(4.2, 22.5, 1.5, 13),
      stroke: IconPalette.charcoal,
      strokeWidth: 1.6,
    );
    // Tay cầm nhựa đen ngắn.
    rr(canvas, const Rect.fromLTWH(-4.6, 8.5, 9.2, 5.2), 2.2,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.4);
    // Viền xanh dương đậm và dải cam-đỏ sát tay cầm.
    rr(canvas, const Rect.fromLTWH(-6, 4.2, 12, 4.6), 1.2,
        fill: IconPalette.navyBlue, stroke: o, strokeWidth: 1.2);
    line(canvas, const Offset(-5.4, 3.0), const Offset(5.4, 3.0),
        IconPalette.brightRed,
        width: 1.5);
    line(canvas, const Offset(-5.2, 1.4), const Offset(5.2, 1.4),
        IconPalette.vividOrange,
        width: 1.3);
    // Thân vải ô gấp màu trắng họa tiết giọt nước.
    final body = Path()
      ..moveTo(-6.2, 0.8)
      ..lineTo(-8.2, -10.5)
      ..quadraticBezierTo(-5.5, -17, -1.5, -17.5)
      ..lineTo(1.5, -17.5)
      ..quadraticBezierTo(5.8, -17, 8.2, -10.5)
      ..lineTo(6.2, 0.8)
      ..close();
    shape(canvas, body, fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.6);
    // Nếp gấp vải ô.
    line(canvas, const Offset(-2.4, 0.5), const Offset(-3.2, -16.2),
        IconPalette.lightBlue,
        width: 1.0);
    line(canvas, const Offset(2.4, 0.5), const Offset(3.2, -16.2),
        IconPalette.lightBlue,
        width: 1.0);
    _rainDrop(canvas, const Offset(-3.8, -6.5), 1.7, IconPalette.royalBlue);
    _rainDrop(canvas, const Offset(0.2, -11.5), 1.6, IconPalette.skyBlue);
    _rainDrop(canvas, const Offset(3.8, -5.5), 1.6, IconPalette.brightRed);
    _rainDrop(canvas, const Offset(0.0, -3.5), 1.5, IconPalette.vividOrange);
    _rainDrop(canvas, const Offset(-3.6, -12.5), 1.3, IconPalette.royalBlue);
    // Dây cài giữa thân ô.
    rr(canvas, const Rect.fromLTWH(-6.7, -3.0, 13.4, 2.3), 0.9,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 0.9);
    canvas.restore();
  }

  void _rainDrop(Canvas canvas, Offset c, double r, Color color) {
    shape(
      canvas,
      Path()
        ..moveTo(c.dx, c.dy - r)
        ..quadraticBezierTo(c.dx + r * 0.9, c.dy + r * 0.2, c.dx, c.dy + r)
        ..quadraticBezierTo(c.dx - r * 0.9, c.dy + r * 0.2, c.dx, c.dy - r)
        ..close(),
      fill: color,
    );
  }
}

class UngCaoSuPainter extends ItemIconPainter {
  const UngCaoSuPainter();
  @override
  void draw(Canvas canvas) {
    // Đôi ủng cao su hồng cánh sen chấm bi trắng, đế răng cưa.
    _drawBoot(canvas, mirror: false, dx: 0);
    _drawBoot(canvas, mirror: true, dx: 0);
  }

  void _drawBoot(Canvas canvas, {required bool mirror, required double dx}) {
    const o = IconPalette.outline;
    canvas.save();
    if (mirror) {
      canvas.translate(48, 0);
      canvas.scale(-1, 1);
    }
    canvas.translate(dx, 0);
    final boot = Path()
      ..moveTo(14.5, 9)
      ..lineTo(23.5, 9)
      ..lineTo(23.5, 29)
      ..quadraticBezierTo(23.5, 33, 22, 36.5)
      ..lineTo(8, 36.5)
      ..quadraticBezierTo(5.5, 35.5, 6, 32.5)
      ..quadraticBezierTo(7.5, 29.5, 13.2, 27.5)
      ..lineTo(14.5, 24)
      ..close();
    shape(canvas, boot, fill: IconPalette.berryPink, stroke: o, strokeWidth: 1.6);
    // Viền cổ ủng.
    rr(canvas, const Rect.fromLTWH(13.8, 7.8, 10.4, 2.8), 1.2,
        fill: IconPalette.berryPinkDark, stroke: o, strokeWidth: 1.2);
    // Đế răng cưa dày màu hồng đậm.
    final sole = Path()
      ..moveTo(6.2, 36)
      ..lineTo(22.6, 36)
      ..lineTo(22.6, 39.2)
      ..lineTo(18.0, 39.2)
      ..lineTo(17.5, 37.9)
      ..lineTo(13.5, 37.9)
      ..lineTo(13.0, 39.2)
      ..lineTo(6.8, 39.2)
      ..close();
    shape(canvas, sole,
        fill: IconPalette.berryPinkDark, stroke: o, strokeWidth: 1.3);
    // Chấm bi trắng.
    for (final dot in const [
      Offset(17.2, 13.5),
      Offset(21.2, 15.5),
      Offset(16.2, 19.0),
      Offset(20.6, 21.5),
      Offset(16.8, 25.0),
      Offset(20.8, 28.0),
      Offset(14.5, 30.8),
      Offset(9.8, 33.0),
      Offset(18.5, 33.2),
    ]) {
      circle(canvas, dot, 1.15, fill: IconPalette.pureWhite);
    }
    canvas.restore();
  }
}

class TuiZipPainter extends ItemIconPainter {
  const TuiZipPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Túi nilon trong suốt (hơi xám bạc nhẹ) + đường khóa xanh dương + chốt trắng bên trái.
    rr(canvas, const Rect.fromLTWH(5, 9, 38, 30), 2.5,
        fill: const Color(0xFFEFF3F6), stroke: o, strokeWidth: 1.6);
    // Phản quang chéo tạo cảm giác màng nhựa trong suốt.
    shape(
      canvas,
      Path()
        ..moveTo(10, 15)
        ..lineTo(20, 15)
        ..lineTo(11, 37)
        ..lineTo(6.5, 37)
        ..close(),
      fill: const Color(0xFFFFFFFF).withValues(alpha: 0.72),
    );
    shape(
      canvas,
      Path()
        ..moveTo(27, 15)
        ..lineTo(35, 15)
        ..lineTo(26, 37)
        ..lineTo(21, 37)
        ..close(),
      fill: const Color(0xFFFFFFFF).withValues(alpha: 0.55),
    );
    // Thanh khóa kéo màu xanh dương sát miệng túi.
    rr(canvas, const Rect.fromLTWH(5.8, 9.8, 36.4, 4.6), 1.0,
        fill: IconPalette.royalBlue, stroke: o, strokeWidth: 1.1);
    line(canvas, const Offset(6.5, 12.1), const Offset(41.5, 12.1),
        IconPalette.skyBlue,
        width: 1.2);
    // Nút trượt màu trắng ở phía bên trái (giống ảnh thật).
    rr(canvas, const Rect.fromLTWH(9.5, 8.2, 5.2, 7.0), 1.4,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.2);
    // Vạch tam giác dập nổi rất nhẹ ở giữa túi gợi nhãn túi zip.
    shape(
      canvas,
      Path()
        ..moveTo(13, 21)
        ..lineTo(35, 21)
        ..lineTo(13, 28)
        ..close(),
      fill: IconPalette.lightBlue.withValues(alpha: 0.25),
      stroke: IconPalette.steel.withValues(alpha: 0.55),
      strokeWidth: 0.8,
    );
    // Gân khóa kép chạy dưới thanh xanh.
    line(canvas, const Offset(6.5, 16.0), const Offset(41.5, 16.0),
        IconPalette.skyBlue.withValues(alpha: 0.45),
        width: 0.8);
    // Viền đáy túi hàn nhiệt nhẹ.
    line(canvas, const Offset(7, 36.5), const Offset(41, 36.5),
        IconPalette.steel.withValues(alpha: 0.8),
        width: 1.1);
  }
}

class DenPinPainter extends ItemIconPainter {
  const DenPinPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Đèn pin kim loại đen nhám, chóa phản quang bạc, khe tản nhiệt, nút bạc.
    canvas.save();
    canvas.translate(24, 24);
    canvas.rotate(-0.68);
    // Thân cầm đen nhám có khứa nhám.
    rr(canvas, const Rect.fromLTWH(-1, -4.8, 19, 9.6), 2.0,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.5);
    // Nắp đuôi.
    rr(canvas, const Rect.fromLTWH(16.5, -5.2, 4.2, 10.4), 1.6,
        fill: const Color(0xFF282625), stroke: o, strokeWidth: 1.3);
    // Đường gờ thân + phản sáng kim loại.
    line(canvas, const Offset(2, -2.8), const Offset(15.5, -2.8),
        IconPalette.slate,
        width: 1.1);
    for (var x = 4.0; x <= 14.0; x += 2.5) {
      line(canvas, Offset(x, -4.0), Offset(x, 4.0), const Color(0xFF242220),
          width: 0.9);
    }
    // Cổ đèn với khe tản nhiệt.
    rr(canvas, const Rect.fromLTWH(-6.5, -6.2, 6.2, 12.4), 1.5,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.3);
    for (var x = -5.0; x <= -1.8; x += 1.6) {
      line(canvas, Offset(x, -5.5), Offset(x, 5.5), const Color(0xFF1F1D1C),
          width: 0.9);
    }
    // Đầu đèn loe rộng màu đen nhám.
    final head = Path()
      ..moveTo(-6.2, -6.2)
      ..lineTo(-14.5, -9.2)
      ..lineTo(-16.5, -8.5)
      ..lineTo(-16.5, 8.5)
      ..lineTo(-14.5, 9.2)
      ..lineTo(-6.2, 6.2)
      ..close();
    shape(canvas, head, fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.6);
    line(canvas, const Offset(-13.5, -6.5), const Offset(-7, -4.2),
        IconPalette.slate,
        width: 1.2);
    // Chóa phản quang bạc bên trong mặt trước đèn.
    oval(canvas, const Rect.fromLTWH(-19.5, -8.6, 6.6, 17.2),
        fill: IconPalette.steel, stroke: o);
    oval(canvas, const Rect.fromLTWH(-18.1, -6.5, 4.1, 13.0),
        fill: IconPalette.pureWhite);
    circle(canvas, const Offset(-15.7, 0), 1.9,
        fill: IconPalette.foamYellow, stroke: IconPalette.steelDark, strokeWidth: 0.8);
    // Nút bấm tròn bằng kim loại bạc trên thân.
    circle(canvas, const Offset(2.2, 0), 1.9,
        fill: IconPalette.steel, stroke: o, strokeWidth: 0.9);
    canvas.restore();
  }
}

class PinTieuPainter extends ItemIconPainter {
  const PinTieuPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Pin tiểu AA nằm ngang màu xanh dương đậm, cực (+) bạc ở bên trái, sọc trắng.
    // Nút cực dương bên trái.
    rr(canvas, const Rect.fromLTWH(3.0, 20.5, 3.8, 7.0), 1.4,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.4);
    // Thân trụ pin màu xanh dương đậm.
    rr(canvas, const Rect.fromLTWH(6.2, 14.5, 36.8, 19.0), 2.5,
        fill: IconPalette.royalBlue, stroke: o, strokeWidth: 1.7);
    // Đuôi cực âm bạc bên phải.
    rr(canvas, const Rect.fromLTWH(41.2, 15.2, 2.2, 17.6), 0.9,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.0);
    // Ánh sáng trụ ngang phía trên thân pin.
    rr(canvas, const Rect.fromLTWH(7.4, 16.0, 32.8, 4.0), 1.5,
        fill: IconPalette.skyBlue.withValues(alpha: 0.55));
    // Bóng tối phía dưới tạo độ tròn trụ.
    rr(canvas, const Rect.fromLTWH(7.4, 29.0, 32.8, 3.5), 1.5,
        fill: IconPalette.navyBlue.withValues(alpha: 0.55));
    // 2 tam giác trắng nhỏ bên trái (theo họa tiết bao bì Varta trong ảnh).
    shape(
      canvas,
      Path()
        ..moveTo(8.0, 16.8)
        ..lineTo(13.8, 19.8)
        ..lineTo(8.0, 22.8)
        ..close(),
      fill: IconPalette.pureWhite,
    );
    shape(
      canvas,
      Path()
        ..moveTo(8.0, 25.0)
        ..lineTo(13.8, 28.0)
        ..lineTo(8.0, 31.0)
        ..close(),
      fill: IconPalette.pureWhite,
    );
    // Vạch trắng dọc ngăn cách.
    line(canvas, const Offset(17.5, 15.5), const Offset(17.5, 32.5),
        IconPalette.pureWhite,
        width: 1.8);
    // Chữ cách điệu đơn giản (dải trắng nghiêng) + dấu (+) nhỏ.
    line(canvas, const Offset(20.5, 22.5), const Offset(36.0, 22.5),
        IconPalette.pureWhite,
        width: 2.3);
    line(canvas, const Offset(20.5, 27.2), const Offset(34.5, 27.2),
        IconPalette.pureWhite,
        width: 1.8);
    line(canvas, const Offset(38.0, 17.5), const Offset(38.0, 30.5),
        IconPalette.pureWhite.withValues(alpha: 0.7),
        width: 0.9);
  }
}

class DaoRocGiayPainter extends ItemIconPainter {
  const DaoRocGiayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Dao rọc giấy nhựa hồng đậm đặt chéo, lưỡi bạc trên-trái, khóa trượt & chuôi đen.
    canvas.save();
    canvas.translate(24, 24);
    canvas.rotate(0.58);
    // Lưỡi dao kim loại vát chéo nhô ra bên trái.
    final blade = Path()
      ..moveTo(-14, -4.0)
      ..lineTo(-22.5, -4.0)
      ..lineTo(-19.5, 2.2)
      ..lineTo(-14, 2.2)
      ..close();
    shape(canvas, blade, fill: IconPalette.steel, stroke: o, strokeWidth: 1.3);
    line(canvas, const Offset(-19.0, -3.5), const Offset(-16.5, 1.8),
        IconPalette.steelDark,
        width: 0.9);
    // Thân dao nhựa hồng đậm.
    final body = Path()
      ..moveTo(-14, -5.8)
      ..lineTo(15, -5.8)
      ..lineTo(20, -4.5)
      ..lineTo(20, 6.2)
      ..quadraticBezierTo(10, 8.2, 4, 5.2)
      ..lineTo(-14, 3.8)
      ..close();
    shape(canvas, body, fill: IconPalette.hotPink, stroke: o, strokeWidth: 1.6);
    // Rãnh kim loại ở giữa có răng cưa giữ nấc.
    rr(canvas, const Rect.fromLTWH(-12.5, -2.8, 25.5, 4.4), 0.8,
        fill: IconPalette.steel, stroke: IconPalette.hotPinkDark, strokeWidth: 0.9);
    for (var x = -9.0; x <= 10.0; x += 3.0) {
      line(canvas, Offset(x, -2.6), Offset(x, -1.3), IconPalette.hotPinkDark,
          width: 0.8);
    }
    // Chốt khóa trượt màu đen có gân chống trượt.
    rr(canvas, const Rect.fromLTWH(0.5, -4.4, 8.8, 7.6), 1.5,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.2);
    line(canvas, const Offset(3.0, -3.2), const Offset(3.0, 2.0),
        IconPalette.slate,
        width: 1.0);
    line(canvas, const Offset(5.0, -3.2), const Offset(5.0, 2.0),
        IconPalette.slate,
        width: 1.0);
    line(canvas, const Offset(7.0, -3.2), const Offset(7.0, 2.0),
        IconPalette.slate,
        width: 1.0);
    // Lỗ móc treo nhỏ ở phần tay cầm dưới.
    rr(canvas, const Rect.fromLTWH(9.5, 2.6, 3.8, 2.4), 1.0,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 0.9);
    // Nắp đuôi màu đen bo tròn ở phía phải.
    final cap = Path()
      ..moveTo(15.2, -5.6)
      ..lineTo(20.6, -4.5)
      ..quadraticBezierTo(22.8, 0.8, 20.4, 6.2)
      ..lineTo(15.2, 6.2)
      ..close();
    shape(canvas, cap, fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.4);
    canvas.restore();
  }
}

class BangKeoTrongPainter extends ItemIconPainter {
  const BangKeoTrongPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Cuộn băng keo trong nhìn nghiêng 3/4, lõi nhựa xanh lá cây nổi bật.
    // Thành cuộn băng mờ màu kem vàng nhạt.
    final side = Path()
      ..moveTo(6.5, 20)
      ..lineTo(6.5, 30.5)
      ..arcToPoint(
        const Offset(41.5, 30.5),
        radius: const Radius.elliptical(17.5, 9.5),
        clockwise: false,
      )
      ..lineTo(41.5, 20)
      ..close();
    shape(canvas, side, fill: const Color(0xFFECE9D3), stroke: o, strokeWidth: 1.6);
    // Điểm sáng nhẹ trên thành ngoài tạo độ bóng trong suốt.
    shape(
      canvas,
      Path()
        ..moveTo(11, 24)
        ..lineTo(11, 35)
        ..lineTo(17, 36.8)
        ..lineTo(17, 25.8)
        ..close(),
      fill: IconPalette.pureWhite.withValues(alpha: 0.72),
    );
    // Mặt trên cuộn băng keo hình bầu dục.
    oval(canvas, const Rect.fromLTWH(6.5, 10.5, 35, 19),
        fill: const Color(0xFFF4F1DF), stroke: o);
    // Vòng lớp keo mờ đồng tâm.
    ring(canvas, const Rect.fromLTWH(9.5, 12.2, 29, 15.6),
        const Color(0xFFDEDAC0),
        width: 1.1);
    // Lõi nhựa xanh lá cây hai viền lồng nhau đúng như ảnh thật.
    oval(canvas, const Rect.fromLTWH(13.0, 14.2, 22, 11.6),
        fill: IconPalette.emerald, stroke: o);
    oval(canvas, const Rect.fromLTWH(15.2, 15.5, 17.6, 9.0),
        fill: const Color(0xFF4FC193));
    oval(canvas, const Rect.fromLTWH(17.2, 16.5, 13.6, 7.0),
        fill: IconPalette.pureWhite, stroke: IconPalette.emerald);
    // Viền xanh trong thành lõi tạo cảm giác độ sâu 3D.
    shape(
      canvas,
      Path()
        ..moveTo(17.8, 20.5)
        ..arcToPoint(
          const Offset(30.2, 20.5),
          radius: const Radius.elliptical(6.5, 3.3),
          clockwise: false,
        ),
      stroke: IconPalette.emerald,
      strokeWidth: 1.2,
    );
  }
}

class KhanMicrofiberPainter extends ItemIconPainter {
  const KhanMicrofiberPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Khăn lau xanh dương nhạt gấp đôi nhìn xéo 3D, họa tiết kẻ caro chéo và chấm nhỏ.
    final clothTop = Path()
      ..moveTo(19.5, 11.5)
      ..quadraticBezierTo(20.8, 10.5, 22.5, 11.0)
      ..lineTo(42.5, 18.0)
      ..quadraticBezierTo(44.0, 18.8, 43.0, 20.2)
      ..lineTo(28.5, 34.2)
      ..quadraticBezierTo(27.0, 35.4, 25.0, 34.6)
      ..lineTo(5.2, 26.8)
      ..quadraticBezierTo(3.8, 26.0, 5.0, 24.6)
      ..close();
    // Mép vải gấp mỏng phía dưới để rõ là khăn mềm, không phải khối xốp dày.
    final edgeLeft = Path()
      ..moveTo(4.6, 26.2)
      ..lineTo(26.5, 34.8)
      ..lineTo(26.5, 37.0)
      ..lineTo(4.6, 28.4)
      ..close();
    final edgeRight = Path()
      ..moveTo(26.5, 34.8)
      ..lineTo(43.2, 19.6)
      ..lineTo(43.2, 21.8)
      ..lineTo(26.5, 37.0)
      ..close();
    shape(canvas, edgeLeft,
        fill: IconPalette.skyBlueDark, stroke: o, strokeWidth: 1.3);
    shape(canvas, edgeRight,
        fill: IconPalette.skyBlueDark, stroke: o, strokeWidth: 1.3);
    line(canvas, const Offset(6.2, 27.6), const Offset(26.0, 35.8),
        IconPalette.pureWhite.withValues(alpha: 0.45),
        width: 0.7);
    shape(canvas, clothTop,
        fill: IconPalette.skyBlue, stroke: o, strokeWidth: 1.6);

    // Kẻ lưới chéo + chấm nhỏ mô phỏng vân khăn lau.
    canvas.save();
    canvas.clipPath(clothTop);
    for (var i = -2; i <= 5; i++) {
      final t = i * 8.0;
      line(canvas, Offset(t, 6), Offset(t + 26, 38),
          IconPalette.skyBlueDark.withValues(alpha: 0.6),
          width: 1.0);
      line(canvas, Offset(t + 24, 6), Offset(t - 8, 38),
          IconPalette.skyBlueDark.withValues(alpha: 0.6),
          width: 1.0);
    }
    for (var y = 13.0; y <= 33.0; y += 4.2) {
      for (var x = 8.0; x <= 40.0; x += 4.5) {
        circle(canvas, Offset(x, y), 0.52,
            fill: IconPalette.navyBlue.withValues(alpha: 0.55));
      }
    }
    // Ánh sáng mềm lướt qua nếp gấp khăn.
    shape(
      canvas,
      Path()
        ..moveTo(10, 12)
        ..lineTo(26, 12)
        ..lineTo(14, 34)
        ..lineTo(4, 34)
        ..close(),
      fill: IconPalette.pureWhite.withValues(alpha: 0.2),
    );
    canvas.restore();
    shape(canvas, clothTop, stroke: o, strokeWidth: 1.6);
  }
}

class HopKinhPainter extends ItemIconPainter {
  const HopKinhPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Hộp nhựa trong mờ đáy vát góc + nắp nhựa cam có tai kéo nổi bật.
    final body = Path()
      ..moveTo(8.5, 19.5)
      ..lineTo(39.5, 19.5)
      ..lineTo(35.8, 36.0)
      ..quadraticBezierTo(24, 41.2, 12.2, 36.0)
      ..close();
    shape(canvas, body,
        fill: const Color(0xFFF3EFE8), stroke: o, strokeWidth: 1.6);
    // Mặt đáy trong nhìn xuyên nhẹ qua thành hộp mờ.
    shape(
      canvas,
      Path()
        ..moveTo(13.8, 31.8)
        ..lineTo(24, 35.8)
        ..lineTo(34.2, 31.8)
        ..lineTo(35.0, 35.6)
        ..quadraticBezierTo(24, 40.2, 13.0, 35.6)
        ..close(),
      fill: IconPalette.steel.withValues(alpha: 0.35),
    );
    // Phản quang trắng trên thành trước hộp nhựa.
    shape(
      canvas,
      Path()
        ..moveTo(12.2, 22)
        ..lineTo(17.2, 22)
        ..lineTo(18.0, 36.0)
        ..lineTo(14.5, 34.8)
        ..close(),
      fill: const Color(0xFFFFFFFF).withValues(alpha: 0.65),
    );
    // Nắp nhựa màu cam vuông bo góc nhìn 3/4 (sát dáng hộp trong ảnh thật).
    final lid = Path()
      ..moveTo(9.0, 14.8)
      ..quadraticBezierTo(24, 10.6, 39.0, 14.8)
      ..quadraticBezierTo(43.2, 16.4, 41.2, 19.6)
      ..lineTo(27.6, 23.8)
      ..quadraticBezierTo(24, 24.8, 20.4, 23.8)
      ..lineTo(6.8, 19.6)
      ..quadraticBezierTo(4.8, 16.4, 9.0, 14.8)
      ..close();
    final lidRim = Path()
      ..moveTo(6.0, 17.8)
      ..lineTo(6.0, 20.4)
      ..lineTo(20.6, 25.0)
      ..quadraticBezierTo(24, 26.0, 27.4, 25.0)
      ..lineTo(42.0, 20.4)
      ..lineTo(42.0, 17.8)
      ..lineTo(27.6, 23.8)
      ..quadraticBezierTo(24, 24.8, 20.4, 23.8)
      ..close();
    shape(canvas, lidRim,
        fill: IconPalette.vividOrangeDark, stroke: o, strokeWidth: 1.4);
    shape(canvas, lid,
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.6);
    // Tai kéo nắp trước hơi cụp xuống giống ảnh thực tế.
    shape(
      canvas,
      Path()
        ..moveTo(19.0, 22.8)
        ..quadraticBezierTo(24, 29.0, 29.0, 22.8)
        ..close(),
      fill: IconPalette.vividOrange,
      stroke: o,
      strokeWidth: 1.4,
    );
    // Tai nhỏ hai bên nắp.
    circle(canvas, const Offset(5.6, 18.6), 1.5,
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.2);
    circle(canvas, const Offset(42.4, 18.6), 1.5,
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.2);
    // Rãnh lõm phía trên nắp.
    shape(
      canvas,
      Path()
        ..moveTo(11.6, 16.2)
        ..quadraticBezierTo(24, 13.0, 36.4, 16.2)
        ..lineTo(35.0, 19.0)
        ..quadraticBezierTo(24, 22.2, 13.0, 19.0)
        ..close(),
      stroke: IconPalette.vividOrangeDark,
      strokeWidth: 1.1,
    );
  }
}

class TuiVaiPainter extends ItemIconPainter {
  const TuiVaiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Túi vải tote vàng có đáy kem nâu, túi ngoài cam và hai quai vải dài màu kem.
    // Quai sau.
    shape(
      canvas,
      Path()
        ..moveTo(17.5, 19)
        ..quadraticBezierTo(24, 1.5, 30.5, 19),
      stroke: IconPalette.beige,
      strokeWidth: 3.4,
    );
    shape(
      canvas,
      Path()
        ..moveTo(17.5, 19)
        ..quadraticBezierTo(24, 1.5, 30.5, 19),
      stroke: o,
      strokeWidth: 1.2,
    );
    // Thân túi vải vàng.
    final bag = Path()
      ..moveTo(10.5, 18.5)
      ..lineTo(37.5, 18.5)
      ..lineTo(36.0, 41.5)
      ..lineTo(12.0, 41.5)
      ..close();
    shape(canvas, bag,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.6);
    // Túi nhỏ phía trước màu cam.
    rr(canvas, const Rect.fromLTWH(16.8, 25.5, 14.4, 11.5), 1.0,
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.1);
    line(canvas, const Offset(17.2, 27.6), const Offset(30.8, 27.6),
        IconPalette.vividOrangeDark,
        width: 0.9);
    // Tem tròn đỏ-trắng nhỏ ở giữa miệng túi cam.
    circle(canvas, const Offset(24, 27.2), 2.3,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 0.7);
    circle(canvas, const Offset(24, 27.2), 1.3, fill: IconPalette.brightRed);
    // Phần đáy túi màu kem/nâu nhạt.
    shape(
      canvas,
      Path()
        ..moveTo(10.8, 36.2)
        ..lineTo(37.2, 36.2)
        ..lineTo(35.8, 41.8)
        ..lineTo(12.2, 41.8)
        ..close(),
      fill: IconPalette.beige,
      stroke: o,
      strokeWidth: 1.5,
    );
    // Hai dây quai vải kem chạy dọc thân từ miệng túi xuống đáy.
    rr(canvas, const Rect.fromLTWH(15.2, 18.5, 3.3, 17.8), 0.5,
        fill: IconPalette.beige, stroke: o, strokeWidth: 1.0);
    rr(canvas, const Rect.fromLTWH(29.5, 18.5, 3.3, 17.8), 0.5,
        fill: IconPalette.beige, stroke: o, strokeWidth: 1.0);
    // Quai xách vòng trước.
    shape(
      canvas,
      Path()
        ..moveTo(16.8, 18.8)
        ..quadraticBezierTo(24, 2.2, 31.2, 18.8),
      stroke: o,
      strokeWidth: 4.8,
    );
    shape(
      canvas,
      Path()
        ..moveTo(16.8, 18.8)
        ..quadraticBezierTo(24, 2.2, 31.2, 18.8),
      stroke: IconPalette.beige,
      strokeWidth: 2.5,
    );
  }
}

class KepTuiPainter extends ItemIconPainter {
  const KepTuiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Kẹp nhựa cài miệng túi bánh mì màu kem vàng nhạt, cạnh khía và khe lỗ khóa.
    final clip = Path()
      // Cạnh trên + góc phải vát nhẹ + tai trên-phải.
      ..moveTo(12.2, 8.5)
      ..lineTo(34.2, 8.5)
      ..lineTo(37.2, 11.2)
      ..quadraticBezierTo(37.0, 13.4, 39.8, 14.2)
      ..quadraticBezierTo(41.5, 15.8, 39.4, 17.6)
      ..lineTo(38.0, 18.2)
      ..lineTo(38.0, 29.2)
      // Khía hõm và tai dưới-phải.
      ..quadraticBezierTo(35.6, 31.4, 38.2, 33.6)
      ..lineTo(40.0, 34.5)
      ..quadraticBezierTo(41.2, 37.8, 37.6, 39.5)
      ..lineTo(26.6, 39.5)
      // Khe mở chữ V hẹp ở đáy + hai ngàm kẹp cong + vòm tròn đặc trưng của kẹp bánh mì.
      ..lineTo(24.5, 34.2)
      ..quadraticBezierTo(27.8, 34.6, 29.2, 32.8)
      ..quadraticBezierTo(30.4, 31.0, 28.4, 29.0)
      ..quadraticBezierTo(27.6, 28.2, 29.2, 27.2)
      ..arcToPoint(
        const Offset(18.8, 27.2),
        radius: const Radius.circular(5.5),
        clockwise: false,
      )
      ..quadraticBezierTo(20.4, 28.2, 19.6, 29.0)
      ..quadraticBezierTo(17.6, 31.0, 18.8, 32.8)
      ..quadraticBezierTo(20.2, 34.6, 23.5, 34.2)
      ..lineTo(21.4, 39.5)
      // Góc dưới-trái, tai dưới-trái, cạnh trái, khía và tai trên-trái.
      ..lineTo(11.2, 39.5)
      ..quadraticBezierTo(8.5, 36.2, 7.6, 34.0)
      ..quadraticBezierTo(6.2, 31.5, 8.6, 29.8)
      ..lineTo(10.0, 29.0)
      ..lineTo(10.0, 17.5)
      ..quadraticBezierTo(12.2, 15.2, 9.8, 13.8)
      ..quadraticBezierTo(6.8, 12.6, 8.6, 10.2)
      ..quadraticBezierTo(10.0, 8.6, 12.2, 8.5)
      ..close();

    // Bóng đổ cạnh dày bên phải & đáy tạo cảm giác miếng nhựa nổi.
    canvas.save();
    canvas.translate(1.2, 1.5);
    shape(canvas, clip, fill: IconPalette.clipCreamDark);
    canvas.restore();
    shape(canvas, clip,
        fill: IconPalette.clipCream, stroke: o, strokeWidth: 1.7);
    // Phản quang nhẹ sát mép trên miếng nhựa.
    line(canvas, const Offset(13.5, 11.2), const Offset(33.5, 11.2),
        IconPalette.pureWhite.withValues(alpha: 0.65),
        width: 1.4);
  }
}
