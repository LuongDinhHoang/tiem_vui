import 'package:flutter/material.dart';

import 'icon_base.dart';

class KeoDanGiayPainter extends ItemIconPainter {
  const KeoDanGiayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Thỏi keo dán giấy hình trụ trắng đứng, nắp trắng, nhãn viền đỏ-đen + 2 chấm đỏ.
    // Đáy vặn có gân nổi màu trắng.
    rr(canvas, const Rect.fromLTWH(16.2, 38.2, 15.6, 5.2), 1.6,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.5);
    for (var x = 19.2; x <= 28.8; x += 3.2) {
      line(canvas, Offset(x, 38.8), Offset(x, 42.8), IconPalette.steel,
          width: 1.0);
    }
    // Thân nhãn chính màu trắng.
    rr(canvas, const Rect.fromLTWH(16.0, 14.5, 16.0, 24.0), 1.0,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.5);
    // Dải đen ở đáy nhãn.
    rr(canvas, const Rect.fromLTWH(16.5, 34.0, 15.0, 4.0), 0.2,
        fill: IconPalette.charcoal);
    // Viền đỏ dưới và viền đỏ trên nhãn.
    rr(canvas, const Rect.fromLTWH(16.5, 32.0, 15.0, 2.0), 0.2,
        fill: IconPalette.brightRed);
    rr(canvas, const Rect.fromLTWH(16.5, 15.0, 15.0, 2.2), 0.2,
        fill: IconPalette.brightRed);
    // Vạch chữ xám mờ + 2 chấm tròn đỏ đặc trưng.
    line(canvas, const Offset(19.0, 20.0), const Offset(29.0, 20.0),
        IconPalette.charcoal,
        width: 1.7);
    line(canvas, const Offset(19.0, 22.8), const Offset(27.8, 22.8),
        IconPalette.brightRed,
        width: 1.4);
    circle(canvas, const Offset(21.0, 28.0), 2.1, fill: IconPalette.brightRed);
    circle(canvas, const Offset(27.0, 28.0), 2.1, fill: IconPalette.brightRed);
    // Nắp trắng bo tròn trên đỉnh.
    rr(canvas, const Rect.fromLTWH(15.6, 5.0, 16.8, 10.2), 3.6,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.6);
    line(canvas, const Offset(18.5, 6.8), const Offset(18.5, 13.5),
        IconPalette.steel.withValues(alpha: 0.7),
        width: 1.4);
  }
}

class KeoNhoPainter extends ItemIconPainter {
  const KeoNhoPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Kéo mũi bạc đặt nghiêng lên-trái, hai tay cầm bầu dục màu cam tươi (sát ảnh thật).
    canvas.save();
    canvas.translate(24, 24);
    canvas.rotate(-0.55);
    // Lưỡi trên.
    shape(
      canvas,
      Path()
        ..moveTo(-2.5, 1)
        ..lineTo(-17.5, -6.5)
        ..lineTo(-14.5, -1.8)
        ..lineTo(1.5, 4.0)
        ..close(),
      fill: IconPalette.steel,
      stroke: o,
      strokeWidth: 1.4,
    );
    // Lưỡi dưới.
    shape(
      canvas,
      Path()
        ..moveTo(-2.5, -1)
        ..lineTo(-15.5, 7.2)
        ..lineTo(-12.2, 1.8)
        ..lineTo(1.5, -3.5)
        ..close(),
      fill: IconPalette.silver,
      stroke: o,
      strokeWidth: 1.4,
    );
    // Chốt xoay.
    circle(canvas, const Offset(-3.0, 0), 1.7,
        fill: IconPalette.steelDark, stroke: o, strokeWidth: 0.9);
    // Cổ kim loại nối ra hai vòng cầm cam.
    line(canvas, const Offset(0, 1.5), const Offset(6, 5.5), IconPalette.steel,
        width: 2.8);
    line(canvas, const Offset(0, -1.5), const Offset(6, -5.5), IconPalette.steel,
        width: 2.8);
    // Hai quai cầm bầu dục màu cam bất đối xứng.
    canvas.save();
    canvas.translate(11.5, 7.2);
    canvas.rotate(0.18);
    ring(canvas, const Rect.fromLTWH(-7.2, -4.4, 14.4, 8.8), o, width: 4.8);
    ring(canvas, const Rect.fromLTWH(-7.2, -4.4, 14.4, 8.8),
        IconPalette.vividOrange,
        width: 2.8);
    canvas.restore();
    canvas.save();
    canvas.translate(10.8, -7.2);
    canvas.rotate(-0.18);
    ring(canvas, const Rect.fromLTWH(-6.4, -4.2, 12.8, 8.4), o, width: 4.8);
    ring(canvas, const Rect.fromLTWH(-6.4, -4.2, 12.8, 8.4),
        IconPalette.vividOrange,
        width: 2.8);
    canvas.restore();
    canvas.restore();
  }
}

class MuRongVanhPainter extends ItemIconPainter {
  const MuRongVanhPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Mũ cói đan vàng rơm góc nhìn cao 3/4, ruy băng đen buộc hai đuôi xuống phải-dưới.
    // Vành rộng hình bầu dục.
    oval(canvas, const Rect.fromLTWH(3.5, 11.5, 41, 28),
        fill: IconPalette.straw, stroke: o);
    // Đường đan vòng đồng tâm trên vành.
    ring(canvas, const Rect.fromLTWH(6.8, 14.0, 34.4, 23.0),
        IconPalette.amber.withValues(alpha: 0.7),
        width: 1.0);
    ring(canvas, const Rect.fromLTWH(10.2, 16.5, 27.6, 18.0),
        IconPalette.amber.withValues(alpha: 0.6),
        width: 1.0);
    // Dải ruy băng đen quanh chân chóp + 2 đuôi thả xuống dưới-phải.
    oval(canvas, const Rect.fromLTWH(13.5, 16.2, 21.0, 14.0),
        fill: IconPalette.charcoal, stroke: o);
    // Hai đuôi ruy băng đen.
    shape(
      canvas,
      Path()
        ..moveTo(27.5, 28.0)
        ..lineTo(35.0, 36.2)
        ..lineTo(31.8, 37.2)
        ..lineTo(25.2, 29.0)
        ..close(),
      fill: IconPalette.charcoal,
      stroke: o,
      strokeWidth: 1.0,
    );
    shape(
      canvas,
      Path()
        ..moveTo(28.5, 27.4)
        ..lineTo(39.8, 31.6)
        ..lineTo(37.6, 33.8)
        ..lineTo(27.2, 29.2)
        ..close(),
      fill: IconPalette.charcoal,
      stroke: o,
      strokeWidth: 1.0,
    );
    // Chóp mũ cói hơi vuông/lõm kiểu fedora.
    final crown = Path()
      ..moveTo(15.2, 22.8)
      ..quadraticBezierTo(15.8, 9.5, 24.0, 9.0)
      ..quadraticBezierTo(32.2, 9.5, 32.8, 22.8)
      ..quadraticBezierTo(24.0, 27.2, 15.2, 22.8)
      ..close();
    shape(canvas, crown, fill: IconPalette.straw, stroke: o, strokeWidth: 1.5);
    // Lõm đỉnh mũ.
    oval(canvas, const Rect.fromLTWH(19.0, 10.6, 10.0, 6.2),
        fill: IconPalette.amber.withValues(alpha: 0.45));
    // Hàng lỗ thoáng mắt cáo quanh thân chóp.
    for (var x = 17.5; x <= 30.5; x += 2.6) {
      final y = 20.6 - (x - 24).abs() * 0.16;
      circle(canvas, Offset(x, y), 0.78, fill: o);
    }
  }
}

class BinhNuocPainter extends ItemIconPainter {
  const BinhNuocPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Bình nước nhựa xanh lá chuối trong suốt, ống hút chéo bên trong, nắp bật có mỏ nhô phải.
    rr(canvas, const Rect.fromLTWH(14.5, 16.5, 19.0, 26.5), 4.2,
        fill: IconPalette.limeGreenLight, stroke: o, strokeWidth: 1.6);
    // Bóng sáng dọc và phần nước trong xanh hơn.
    rr(canvas, const Rect.fromLTWH(15.8, 21.0, 16.4, 20.8), 3.0,
        fill: IconPalette.limeGreen.withValues(alpha: 0.42));
    // Ống hút xanh nhạt nằm chéo bên trong bình.
    line(canvas, const Offset(20.5, 17.2), const Offset(28.5, 41.2),
        IconPalette.pureWhite.withValues(alpha: 0.8),
        width: 2.8);
    line(canvas, const Offset(20.5, 17.2), const Offset(28.5, 41.2),
        IconPalette.limeGreenDark.withValues(alpha: 0.45),
        width: 1.0);
    // Phản quang bóng dọc bên trái thành bình.
    line(canvas, const Offset(17.5, 19.5), const Offset(17.5, 39.5),
        IconPalette.pureWhite.withValues(alpha: 0.72),
        width: 1.7);
    // Đầu ống hút nhô lên trên nắp.
    rr(canvas, const Rect.fromLTWH(19.0, 7.6, 3.0, 4.4), 0.8,
        fill: IconPalette.limeGreenDark, stroke: o, strokeWidth: 1.1);
    // Nắp nhựa xanh lá chuối đặc có cánh vòi nhô lên bên phải.
    final cap = Path()
      ..moveTo(14.0, 17.0)
      ..lineTo(14.8, 11.2)
      ..lineTo(29.0, 10.6)
      ..lineTo(38.0, 6.4)
      ..lineTo(36.2, 10.6)
      ..lineTo(33.4, 12.2)
      ..lineTo(34.0, 17.0)
      ..close();
    shape(canvas, cap, fill: IconPalette.limeGreen, stroke: o, strokeWidth: 1.6);
    line(canvas, const Offset(15.2, 16.0), const Offset(32.8, 16.0),
        IconPalette.limeGreenDark,
        width: 1.1);
  }
}

class KhanUotPainter extends ItemIconPainter {
  const KhanUotPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Gói khăn ướt xanh dương có dải hồng & răng cưa đỏ, kèm khăn trắng và khăn vàng gấp tam giác.
    rr(canvas, const Rect.fromLTWH(6.5, 7.5, 35.0, 33.0), 2.5,
        fill: IconPalette.skyBlue, stroke: o, strokeWidth: 1.6);
    // Viền răng cưa đỏ trên mép trên túi.
    shape(
      canvas,
      Path()
        ..moveTo(14, 12.5)
        ..lineTo(18, 9.2)
        ..lineTo(22, 12.2)
        ..lineTo(25, 9.0)
        ..lineTo(29, 12.2)
        ..lineTo(33, 9.5)
        ..lineTo(36, 12.5)
        ..close(),
      fill: IconPalette.brightRed,
    );
    // Dải sóng màu hồng đậm ở phần dưới bao bì xanh.
    shape(
      canvas,
      Path()
        ..moveTo(9.5, 35.5)
        ..quadraticBezierTo(20, 31.8, 38.5, 36.2)
        ..lineTo(38.5, 38.4)
        ..quadraticBezierTo(20, 34.0, 9.5, 37.5)
        ..close(),
      fill: IconPalette.berryPink,
    );
    // Khăn trắng nằm ngang phía sau, ló ra hai bên.
    rr(canvas, const Rect.fromLTWH(3.5, 13.8, 41.0, 17.0), 3.0,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.4);
    // Khăn vàng nhạt gấp chồng ở giữa với đường may nắp vòm.
    rr(canvas, const Rect.fromLTWH(10.5, 15.8, 27.0, 17.5), 1.8,
        fill: IconPalette.wipeYellow, stroke: o, strokeWidth: 1.5);
    shape(
      canvas,
      Path()
        ..moveTo(11.0, 21.8)
        ..quadraticBezierTo(24.0, 39.5, 37.0, 21.8),
      stroke: IconPalette.wipeYellowDark,
      strokeWidth: 1.4,
    );
    shape(
      canvas,
      Path()
        ..moveTo(11.0, 21.8)
        ..quadraticBezierTo(24.0, 39.0, 37.0, 21.8),
      stroke: o.withValues(alpha: 0.45),
      strokeWidth: 0.8,
    );
  }
}

class TamBongHaiPainter extends ItemIconPainter {
  const TamBongHaiPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Miếng rửa chén 3D: lớp cọ nhám xanh lá đậm Ở TRÊN, mút xốp vàng Ở DƯỚI (đúng ảnh thật).
    // Mút vàng mặt trước (hướng xuống-trái) và mặt bên (hướng lên-phải).
    final foamFront = Path()
      ..moveTo(5.5, 22.8)
      ..lineTo(31.5, 29.8)
      ..lineTo(31.5, 38.8)
      ..lineTo(5.5, 31.2)
      ..close();
    final foamSide = Path()
      ..moveTo(31.5, 29.8)
      ..lineTo(42.8, 20.8)
      ..lineTo(42.8, 29.4)
      ..lineTo(31.5, 38.8)
      ..close();
    shape(canvas, foamFront,
        fill: const Color(0xFFECE282), stroke: o, strokeWidth: 1.5);
    shape(canvas, foamSide,
        fill: IconPalette.spongeYellow, stroke: o, strokeWidth: 1.5);
    // Chấm lỗ bọt xốp trên mặt vàng.
    for (final p in const [
      Offset(10.5, 28.0),
      Offset(16.0, 30.8),
      Offset(22.5, 31.2),
      Offset(27.5, 34.4),
      Offset(13.0, 31.8),
      Offset(36.0, 31.0),
      Offset(39.2, 26.8),
    ]) {
      circle(canvas, p, 0.72, fill: IconPalette.spongeDark);
    }

    // Lớp cọ nhám xanh lá cây dày nằm trên cùng.
    final scrubFront = Path()
      ..moveTo(5.5, 19.2)
      ..lineTo(31.5, 26.2)
      ..lineTo(31.5, 30.2)
      ..lineTo(5.5, 23.0)
      ..close();
    final scrubSide = Path()
      ..moveTo(31.5, 26.2)
      ..lineTo(42.8, 17.2)
      ..lineTo(42.8, 21.0)
      ..lineTo(31.5, 30.2)
      ..close();
    final scrubTop = Path()
      ..moveTo(5.5, 19.2)
      ..lineTo(17.5, 10.2)
      ..lineTo(42.8, 17.2)
      ..lineTo(31.5, 26.2)
      ..close();
    shape(canvas, scrubFront,
        fill: IconPalette.spongeGreenDark, stroke: o, strokeWidth: 1.4);
    shape(canvas, scrubSide,
        fill: IconPalette.spongeGreenDark, stroke: o, strokeWidth: 1.4);
    shape(canvas, scrubTop,
        fill: IconPalette.spongeGreen, stroke: o, strokeWidth: 1.6);
    // Vân nhám lấm tấm trên mặt xanh lá.
    for (final s in const [
      Offset(13.5, 16.5),
      Offset(19.0, 14.2),
      Offset(24.5, 15.8),
      Offset(18.5, 18.8),
      Offset(24.0, 20.5),
      Offset(29.8, 17.8),
      Offset(34.5, 19.0),
      Offset(30.5, 22.0),
      Offset(12.2, 19.4),
    ]) {
      circle(canvas, s, 0.75, fill: IconPalette.spongeGreenDark);
    }
  }
}
