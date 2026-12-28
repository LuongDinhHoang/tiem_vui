import 'package:flutter/material.dart';

import 'icon_base.dart';

class KeoDanGiayPainter extends ItemIconPainter {
  const KeoDanGiayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Thỏi keo dán giấy mở nắp: thân vàng-đỏ quen thuộc, lộ lõi sáp keo trắng bên trên, nắp đỏ đặt cạnh.
    canvas.save();
    canvas.translate(18.6, 25.0);
    canvas.rotate(-0.32);

    // Đáy vặn màu đỏ có gân nổi.
    rr(canvas, const Rect.fromLTWH(-6.8, 11.8, 13.6, 4.6), 1.4,
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.4);
    for (var x = -4.2; x <= 4.2; x += 2.8) {
      line(canvas, Offset(x, 12.4), Offset(x, 15.8),
          IconPalette.red.withValues(alpha: 0.7),
          width: 0.9);
    }

    // Lõi keo sáp màu trắng kem nhô gọn ra khỏi miệng tuýp.
    rr(canvas, const Rect.fromLTWH(-4.6, -18.0, 9.2, 9.8), 1.4,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.4);
    oval(canvas, const Rect.fromLTWH(-4.6, -19.5, 9.2, 3.4),
        fill: const Color(0xFFFFFFFF), stroke: o);
    line(canvas, const Offset(-2.3, -15.5), const Offset(-2.3, -10.8),
        IconPalette.lightBlue.withValues(alpha: 0.55),
        width: 1.3);

    // Thân tuýp keo màu vàng ấm nổi bật.
    rr(canvas, const Rect.fromLTWH(-6.8, -9.8, 13.6, 22.0), 1.2,
        fill: IconPalette.rainYellow, stroke: o, strokeWidth: 1.6);
    // Dải nhãn đỏ trên thân và vạch trắng mô phỏng chữ.
    rr(canvas, const Rect.fromLTWH(-6.1, -6.2, 12.2, 5.2), 0.4,
        fill: IconPalette.brightRed);
    line(canvas, const Offset(-3.5, -3.6), const Offset(3.5, -3.6),
        IconPalette.pureWhite,
        width: 1.6);
    rr(canvas, const Rect.fromLTWH(-4.6, 2.2, 9.2, 5.6), 0.8,
        fill: IconPalette.pureWhite, stroke: IconPalette.rainYellowDark, strokeWidth: 0.8);
    line(canvas, const Offset(-2.6, 5.0), const Offset(2.6, 5.0),
        IconPalette.steelDark,
        width: 1.1);
    // Cổ viền trắng sát miệng tuýp.
    rr(canvas, const Rect.fromLTWH(-7.1, -10.5, 14.2, 2.6), 0.9,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.2);
    canvas.restore();

    // Nắp nhựa màu đỏ tháo rời đặt đứng bên cạnh phải.
    rr(canvas, const Rect.fromLTWH(29.8, 25.2, 12.2, 16.0), 2.8,
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.6);
    rr(canvas, const Rect.fromLTWH(29.8, 37.8, 12.2, 3.4), 1.0,
        fill: IconPalette.red, stroke: o, strokeWidth: 1.2);
    line(canvas, const Offset(33.0, 27.6), const Offset(33.0, 35.8),
        IconPalette.pureWhite.withValues(alpha: 0.45),
        width: 1.5);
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
    // Gói khăn giấy ướt nhựa mềm màu xanh da trời, nắp bật bầu dục mở hé lộ tờ khăn trắng rút lên.
    // Hai mép ép nhiệt hai bên gói.
    rr(canvas, const Rect.fromLTWH(3.8, 22.0, 4.4, 15.0), 1.4,
        fill: IconPalette.skyBlueDark, stroke: o, strokeWidth: 1.4);
    rr(canvas, const Rect.fromLTWH(39.8, 22.0, 4.4, 15.0), 1.4,
        fill: IconPalette.skyBlueDark, stroke: o, strokeWidth: 1.4);

    // Thân gói khăn ướt phồng mềm màu xanh da trời.
    rr(canvas, const Rect.fromLTWH(6.8, 18.8, 34.4, 21.8), 6.2,
        fill: IconPalette.skyBlue, stroke: o, strokeWidth: 1.6);
    // Dải nhãn trắng trang trí mặt trước.
    shape(
      canvas,
      Path()
        ..moveTo(7.4, 30.8)
        ..quadraticBezierTo(24.0, 28.2, 40.6, 30.8)
        ..lineTo(40.6, 36.2)
        ..quadraticBezierTo(24.0, 39.2, 7.4, 36.2)
        ..close(),
      fill: IconPalette.pureWhite,
    );
    // Bóng sáng phía trên góc trái gói.
    line(canvas, const Offset(11.0, 21.6), const Offset(17.5, 20.8),
        IconPalette.pureWhite.withValues(alpha: 0.55),
        width: 1.5);
    // Biểu tượng giọt nước tròn bầu ở mặt trước gợi độ ẩm.
    shape(
      canvas,
      Path()
        ..moveTo(24.0, 29.8)
        ..cubicTo(26.2, 32.5, 27.2, 33.8, 27.0, 35.1)
        ..arcToPoint(
          const Offset(21.0, 35.1),
          radius: const Radius.circular(3.05),
          clockwise: true,
        )
        ..cubicTo(20.8, 33.8, 21.8, 32.5, 24.0, 29.8)
        ..close(),
      fill: IconPalette.skyBlueDark,
    );
    circle(canvas, const Offset(22.9, 34.4), 0.75, fill: IconPalette.pureWhite);

    // Nắp bật nhựa trắng mở lật sang bên trái (đặc trưng gói khăn giấy ướt).
    canvas.save();
    canvas.translate(12.2, 16.2);
    canvas.rotate(-0.48);
    oval(canvas, const Rect.fromLTWH(-6.4, -3.5, 12.8, 7.0),
        fill: IconPalette.pureWhite, stroke: o);
    canvas.restore();
    // Viền lỗ nắp nhựa bầu dục trên đỉnh gói.
    oval(canvas, const Rect.fromLTWH(13.8, 17.6, 20.4, 9.6),
        fill: IconPalette.pureWhite, stroke: o);
    oval(canvas, const Rect.fromLTWH(16.4, 19.2, 15.2, 6.2),
        fill: IconPalette.navyBlue.withValues(alpha: 0.25), stroke: o);

    // Tờ khăn giấy ướt màu trắng mềm mại rút nhô lên từ khe mở.
    final sheet = Path()
      ..moveTo(18.6, 23.2)
      ..quadraticBezierTo(15.5, 16.2, 18.2, 10.2)
      ..quadraticBezierTo(21.8, 5.8, 25.5, 8.2)
      ..quadraticBezierTo(28.6, 4.8, 31.6, 9.0)
      ..quadraticBezierTo(33.4, 14.5, 29.2, 23.2)
      ..close();
    shape(canvas, sheet,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.5);
    // Nếp gấp nhẹ trên tờ khăn ướt.
    shape(
      canvas,
      Path()
        ..moveTo(23.2, 22.0)
        ..quadraticBezierTo(22.2, 15.0, 25.2, 8.8),
      stroke: IconPalette.lightBlue,
      strokeWidth: 1.2,
    );
    shape(
      canvas,
      Path()
        ..moveTo(26.5, 22.0)
        ..quadraticBezierTo(27.8, 15.5, 29.4, 10.6),
      stroke: IconPalette.lightBlue,
      strokeWidth: 1.0,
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
