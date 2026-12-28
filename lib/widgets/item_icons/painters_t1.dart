import 'package:flutter/material.dart';

import 'icon_base.dart';

class DenDoiDauPainter extends ItemIconPainter {
  const DenDoiDauPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Đèn đội đầu gọn gàng dễ nhận diện: một vòng dây thun co giãn sạch + cụm đèn rọi tia sáng phía trước.
    // Chùm tia sáng vàng nhạt tỏa ra bên phải-dưới.
    shape(
      canvas,
      Path()
        ..moveTo(27.0, 22.8)
        ..lineTo(44.5, 16.0)
        ..lineTo(44.5, 32.8)
        ..lineTo(27.0, 27.6)
        ..close(),
      fill: IconPalette.foamYellow.withValues(alpha: 0.42),
    );
    line(canvas, const Offset(31.2, 22.5), const Offset(42.5, 18.6),
        IconPalette.vividOrange.withValues(alpha: 0.55),
        width: 1.3);
    line(canvas, const Offset(31.6, 25.2), const Offset(43.2, 24.8),
        IconPalette.vividOrange.withValues(alpha: 0.55),
        width: 1.3);
    line(canvas, const Offset(31.2, 27.8), const Offset(42.5, 30.8),
        IconPalette.vividOrange.withValues(alpha: 0.55),
        width: 1.3);

    // Một vòng dây thun bầu dục duy nhất ôm đầu (không xoắn rối).
    ring(canvas, const Rect.fromLTWH(4.8, 17.5, 21.0, 14.2), o, width: 7.2);
    ring(canvas, const Rect.fromLTWH(4.8, 17.5, 21.0, 14.2),
        IconPalette.charcoal,
        width: 4.8);
    // Sọc xanh rêu nhạt trên mặt dây thun.
    shape(
      canvas,
      Path()
        ..moveTo(7.0, 20.4)
        ..quadraticBezierTo(15.2, 16.8, 22.2, 19.6),
      stroke: IconPalette.teal.withValues(alpha: 0.8),
      strokeWidth: 1.5,
    );
    shape(
      canvas,
      Path()
        ..moveTo(7.0, 28.8)
        ..quadraticBezierTo(15.2, 32.6, 22.2, 29.6),
      stroke: IconPalette.teal.withValues(alpha: 0.8),
      strokeWidth: 1.5,
    );
    // Khóa nhựa nhỏ chỉnh dây ở cạnh trái.
    rr(canvas, const Rect.fromLTWH(2.8, 21.6, 4.0, 6.0), 1.0,
        fill: IconPalette.slate, stroke: o, strokeWidth: 1.1);

    // Cụm đèn đội đầu màu xám rêu gắn trên mặt trước vòng dây.
    final housing = Path()
      ..moveTo(19.0, 18.6)
      ..lineTo(26.5, 17.2)
      ..quadraticBezierTo(30.2, 24.5, 26.5, 32.0)
      ..lineTo(19.0, 30.6)
      ..close();
    shape(canvas, housing, fill: IconPalette.olive, stroke: o, strokeWidth: 1.6);
    // Nút bấm bật tắt phía trên cụm đèn.
    rr(canvas, const Rect.fromLTWH(21.2, 15.6, 4.4, 2.4), 1.0,
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.0);
    // Mặt kính phản quang tròn phát sáng hướng sang phải.
    oval(canvas, const Rect.fromLTWH(25.2, 17.8, 5.4, 13.6),
        fill: IconPalette.steel, stroke: o);
    oval(canvas, const Rect.fromLTWH(26.2, 19.4, 3.8, 10.4),
        fill: IconPalette.foamYellow);
    oval(canvas, const Rect.fromLTWH(27.0, 21.4, 2.2, 6.4),
        fill: IconPalette.pureWhite);
  }
}

class TuiGiuNhietPainter extends ItemIconPainter {
  const TuiGiuNhietPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    const sage = Color(0xFF889578);
    const sageLight = Color(0xFF9BA88B);
    const sageDark = Color(0xFF6F7C61);
    const sageDeep = Color(0xFF566248);
    const strapOlive = Color(0xFF6D7A5E);
    const tabOlive = Color(0xFF7D8B6E);
    const clipBlack = Color(0xFF2F2E2B);

    // 1. Dây đeo vai xanh rêu vồng sang hai bên (vẽ trước để thân túi đè lên).
    final leftStrap = Path()
      ..moveTo(7.4, 22.8)
      ..quadraticBezierTo(1.8, 29.5, 4.6, 35.8)
      ..quadraticBezierTo(6.4, 38.4, 11.4, 36.2);
    shape(canvas, leftStrap, stroke: o, strokeWidth: 5.4);
    shape(canvas, leftStrap, stroke: strapOlive, strokeWidth: 3.4);

    final rightStrap = Path()
      ..moveTo(40.8, 22.8)
      ..quadraticBezierTo(46.2, 29.5, 43.8, 35.4)
      ..quadraticBezierTo(42.2, 37.8, 37.8, 36.4);
    shape(canvas, rightStrap, stroke: o, strokeWidth: 5.4);
    shape(canvas, rightStrap, stroke: strapOlive, strokeWidth: 3.4);
    // Khóa tăng giảm dây màu đen bên phải dưới.
    rr(canvas, const Rect.fromLTWH(41.2, 34.0, 3.8, 2.8), 0.7,
        fill: clipBlack, stroke: o, strokeWidth: 0.7);

    // 2. Quai xách cong bằng vải ở trên nắp túi.
    final handlePath = Path()
      ..moveTo(16.6, 13.8)
      ..quadraticBezierTo(24.6, 5.2, 33.2, 13.8);
    shape(canvas, handlePath, stroke: o, strokeWidth: 4.4);
    shape(canvas, handlePath, stroke: strapOlive, strokeWidth: 2.3);
    shape(
      canvas,
      Path()
        ..moveTo(18.6, 12.2)
        ..quadraticBezierTo(24.6, 6.4, 31.2, 12.2),
      stroke: sageLight.withValues(alpha: 0.6),
      strokeWidth: 0.7,
    );

    // 3. Thân túi giữ nhiệt dạng hộp vuông bo góc (góc 3/4 như ảnh thực tế).
    // Hông trái hơi tối tạo chiều sâu.
    final sidePath = Path()
      ..moveTo(8.8, 16.0)
      ..quadraticBezierTo(8.0, 26.5, 9.2, 36.2)
      ..quadraticBezierTo(9.8, 39.2, 13.8, 40.4)
      ..lineTo(15.2, 40.4)
      ..lineTo(14.0, 16.2)
      ..close();
    shape(canvas, sidePath, fill: sageDark, stroke: o, strokeWidth: 1.5);

    // Mặt trước túi màu xanh rêu nhạt (vải canvas).
    final frontRect = const Rect.fromLTWH(12.2, 16.2, 27.2, 24.4);
    rr(canvas, frontRect, 3.8, fill: sage, stroke: o, strokeWidth: 1.6);

    // 4. Nắp túi phía trên (hơi phồng nhẹ).
    final lidPath = Path()
      ..moveTo(8.9, 15.6)
      ..quadraticBezierTo(10.0, 12.0, 15.6, 11.4)
      ..lineTo(34.2, 11.4)
      ..quadraticBezierTo(38.8, 12.0, 39.3, 15.8)
      ..quadraticBezierTo(26.5, 17.8, 12.4, 16.6)
      ..quadraticBezierTo(9.6, 16.2, 8.9, 15.6)
      ..close();
    shape(canvas, lidPath, fill: sageLight, stroke: o, strokeWidth: 1.5);
    // Ánh sáng nhẹ trên mặt nắp.
    shape(
      canvas,
      Path()
        ..moveTo(13.8, 12.8)
        ..quadraticBezierTo(24.8, 11.9, 35.6, 12.8),
      stroke: IconPalette.pureWhite.withValues(alpha: 0.25),
      strokeWidth: 1.2,
    );

    // 5. Đường khóa kéo chạy quanh mép nắp.
    final zipTrack = Path()
      ..moveTo(9.0, 16.4)
      ..quadraticBezierTo(24.5, 18.8, 39.2, 16.8);
    shape(canvas, zipTrack, stroke: sageDeep, strokeWidth: 2.3);
    shape(
      canvas,
      Path()
        ..moveTo(9.4, 15.6)
        ..quadraticBezierTo(24.5, 17.9, 38.9, 15.9),
      stroke: o.withValues(alpha: 0.7),
      strokeWidth: 0.9,
    );
    // Viền nắp dưới khóa kéo.
    shape(
      canvas,
      Path()
        ..moveTo(9.2, 17.5)
        ..quadraticBezierTo(24.5, 19.7, 39.1, 17.8),
      stroke: o.withValues(alpha: 0.75),
      strokeWidth: 1.0,
    );

    // 6. Ngăn phụ phẳng mặt trước (có đường chỉ may ngang rõ).
    shape(
      canvas,
      Path()
        ..moveTo(13.2, 24.5)
        ..quadraticBezierTo(25.8, 25.0, 38.6, 24.3),
      stroke: sageDeep.withValues(alpha: 0.8),
      strokeWidth: 1.2,
    );
    shape(
      canvas,
      Path()
        ..moveTo(13.2, 23.8)
        ..quadraticBezierTo(25.8, 24.3, 38.6, 23.6),
      stroke: sageLight.withValues(alpha: 0.5),
      strokeWidth: 0.8,
    );
    // Đường may dọc nhẹ ở hai mép ngăn trước tạo cảm giác form vuông.
    line(canvas, const Offset(13.8, 24.8), const Offset(13.8, 39.2),
        sageDeep.withValues(alpha: 0.35), width: 0.9);
    line(canvas, const Offset(37.9, 24.6), const Offset(37.9, 39.0),
        sageDeep.withValues(alpha: 0.35), width: 0.9);
    // Viền đáy túi hơi bóng tối.
    shape(
      canvas,
      Path()
        ..moveTo(13.8, 39.6)
        ..quadraticBezierTo(25.8, 40.3, 38.0, 39.4),
      stroke: sageDeep.withValues(alpha: 0.55),
      strokeWidth: 1.0,
    );

    // 7. Hai đầu khóa kéo kim loại bạc + 2 dây kéo vải song song ở giữa.
    // Dây kéo trái (hơi xòe trái).
    shape(
      canvas,
      Path()
        ..moveTo(24.0, 18.6)
        ..lineTo(23.5, 23.4)
        ..lineTo(25.2, 23.4)
        ..lineTo(25.4, 18.6)
        ..close(),
      fill: tabOlive,
      stroke: o,
      strokeWidth: 0.9,
    );
    // Dây kéo phải (hơi xòe phải).
    shape(
      canvas,
      Path()
        ..moveTo(26.6, 18.6)
        ..lineTo(26.9, 23.4)
        ..lineTo(28.6, 23.4)
        ..lineTo(28.0, 18.6)
        ..close(),
      fill: tabOlive,
      stroke: o,
      strokeWidth: 0.9,
    );
    // Hai cục khóa kéo bạc cạnh nhau.
    rr(canvas, const Rect.fromLTWH(23.8, 16.9, 2.0, 2.0), 0.5,
        fill: IconPalette.steel, stroke: o, strokeWidth: 0.8);
    rr(canvas, const Rect.fromLTWH(26.3, 16.9, 2.0, 2.0), 0.5,
        fill: IconPalette.steel, stroke: o, strokeWidth: 0.8);

    // 8. Móc khóa nhựa đen hai bên hông gắn dây đeo vai.
    // Bên trái.
    rr(canvas, const Rect.fromLTWH(6.5, 19.2, 2.8, 4.4), 0.9,
        fill: clipBlack, stroke: o, strokeWidth: 0.8);
    rr(canvas, const Rect.fromLTWH(6.0, 22.8, 3.6, 1.8), 0.6,
        fill: clipBlack, stroke: o, strokeWidth: 0.7);
    // Bên phải.
    rr(canvas, const Rect.fromLTWH(38.9, 19.2, 2.8, 4.4), 0.9,
        fill: clipBlack, stroke: o, strokeWidth: 0.8);
    rr(canvas, const Rect.fromLTWH(38.6, 22.8, 3.6, 1.8), 0.6,
        fill: clipBlack, stroke: o, strokeWidth: 0.7);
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
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.5);
    oval(canvas, const Rect.fromLTWH(-5.1, -9.6, 10.2, 4.6),
        fill: const Color(0xFFF4A15A), stroke: o);
    _foamDots(canvas, const Offset(0, 1.5));
    canvas.restore();

    // Nút tai 2 (đứng cao bên phải cụm).
    canvas.save();
    canvas.translate(27.0, 19.5);
    canvas.rotate(-0.08);
    rr(canvas, const Rect.fromLTWH(-5.2, -9.5, 10.4, 19.0), 3.2,
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.5);
    oval(canvas, const Rect.fromLTWH(-5.1, -9.6, 10.2, 4.6),
        fill: const Color(0xFFF4A15A), stroke: o);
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
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.0);
  }

  void _foamDots(Canvas canvas, Offset c) {
    for (final d in const [
      Offset(-2.2, -2.0),
      Offset(1.8, -0.8),
      Offset(-1.5, 2.2),
      Offset(2.1, 3.6),
      Offset(0.0, 5.8),
    ]) {
      circle(canvas, c + d, 0.55, fill: IconPalette.vividOrangeDark);
    }
  }
}

class BangKeoHaiMatPainter extends ItemIconPainter {
  const BangKeoHaiMatPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Cuộn băng keo 2 mặt trắng lõi nâu, dải băng chạy ngang từ cạnh dưới-phải rồi xòe tách 2 lớp trắng + lót vàng.
    // Dải băng chính kéo ra từ tiếp tuyến cạnh phải-dưới (mặt dính trắng phía dưới).
    final whiteStrip = Path()
      ..moveTo(22.0, 34.0)
      ..lineTo(43.2, 34.0)
      ..lineTo(43.2, 40.2)
      ..lineTo(18.2, 40.2)
      ..quadraticBezierTo(15.6, 40.0, 14.0, 36.0)
      ..lineTo(20.5, 34.0)
      ..close();
    // Vẽ dải băng trắng trước khi đè thân cuộn lên cho đường nối liền tự nhiên.
    shape(canvas, whiteStrip,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.5);
    // Lớp giấy lót vàng kraft bóc cong ngược lên phải-trên từ giữa dải.
    final kraftPeel = Path()
      ..moveTo(24.8, 34.0)
      ..quadraticBezierTo(34.5, 34.0, 41.2, 26.4)
      ..lineTo(44.2, 30.6)
      ..quadraticBezierTo(37.2, 38.4, 24.8, 37.6)
      ..close();
    shape(canvas, kraftPeel,
        fill: IconPalette.straw, stroke: o, strokeWidth: 1.4);
    shape(
      canvas,
      Path()
        ..moveTo(31.2, 34.8)
        ..quadraticBezierTo(36.2, 34.0, 40.6, 29.4),
      stroke: IconPalette.pureWhite.withValues(alpha: 0.6),
      strokeWidth: 1.2,
    );

    // Thành ngoài cuộn băng trắng nhìn nghiêng 3/4.
    final side = Path()
      ..moveTo(4.8, 17.6)
      ..lineTo(4.8, 28.8)
      ..arcToPoint(
        const Offset(33.2, 28.8),
        radius: const Radius.elliptical(14.2, 7.6),
        clockwise: false,
      )
      ..lineTo(33.2, 17.6)
      ..close();
    shape(canvas, side, fill: const Color(0xFFEDE8DA), stroke: o, strokeWidth: 1.5);
    shape(
      canvas,
      Path()
        ..moveTo(8.8, 21.4)
        ..lineTo(8.8, 32.2)
        ..lineTo(13.8, 33.8)
        ..lineTo(13.8, 23.0)
        ..close(),
      fill: IconPalette.pureWhite.withValues(alpha: 0.8),
    );

    // Mặt trên cuộn băng trắng + vòng lớp + lõi giấy carton nâu.
    oval(canvas, const Rect.fromLTWH(4.8, 10.0, 28.4, 15.2),
        fill: IconPalette.pureWhite, stroke: o);
    ring(canvas, const Rect.fromLTWH(7.4, 11.4, 23.2, 12.4),
        IconPalette.beige,
        width: 1.0);
    oval(canvas, const Rect.fromLTWH(11.8, 13.7, 14.4, 7.8),
        fill: IconPalette.wood, stroke: o);
    oval(canvas, const Rect.fromLTWH(14.2, 15.1, 9.6, 5.0),
        fill: IconPalette.pureWhite, stroke: IconPalette.darkBrown);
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
    // Nắm dây thun mảnh màu vàng cam khoanh tự nhiên (độ dày sợi mỏng giống dây thun thật).
    _thinBand(
      canvas,
      Path()
        ..moveTo(9.2, 18.0)
        ..cubicTo(6.8, 8.8, 20.8, 4.4, 24.8, 11.8)
        ..cubicTo(27.8, 17.5, 20.0, 26.8, 13.6, 26.2)
        ..cubicTo(9.8, 25.8, 10.2, 21.8, 9.2, 18.0)
        ..close(),
    );
    _thinBand(
      canvas,
      Path()
        ..moveTo(18.5, 16.2)
        ..cubicTo(26.2, 8.0, 41.2, 11.5, 39.2, 21.5)
        ..cubicTo(37.6, 29.8, 22.8, 29.6, 17.8, 23.2)
        ..cubicTo(15.6, 20.4, 16.2, 18.6, 18.5, 16.2)
        ..close(),
    );
    // Sợi xoắn vắt ngang bên phải-dưới.
    _thinBand(
      canvas,
      Path()
        ..moveTo(26.2, 22.6)
        ..cubicTo(31.2, 17.8, 43.2, 21.6, 42.4, 31.8)
        ..cubicTo(41.6, 41.8, 29.5, 42.6, 27.6, 33.8)
        ..cubicTo(26.4, 28.2, 23.8, 25.0, 26.2, 22.6)
        ..close(),
    );
    // Vòng dưới-trái mảnh và buông tự nhiên.
    _thinBand(
      canvas,
      Path()
        ..moveTo(6.0, 26.8)
        ..cubicTo(5.6, 18.6, 18.2, 17.6, 25.8, 22.8)
        ..cubicTo(31.6, 26.8, 28.4, 38.4, 19.6, 40.6)
        ..cubicTo(10.6, 42.8, 6.4, 35.6, 6.0, 26.8)
        ..close(),
    );
    // Một sợi nhỏ vắt chéo ở giữa gợi bó dây thun rối nhẹ.
    _thinBand(
      canvas,
      Path()
        ..moveTo(11.4, 32.8)
        ..cubicTo(13.2, 24.4, 26.8, 23.6, 31.2, 28.2)
        ..cubicTo(34.6, 31.8, 28.2, 37.6, 20.6, 36.8)
        ..cubicTo(14.0, 36.2, 10.6, 36.4, 11.4, 32.8)
        ..close(),
    );
  }

  void _thinBand(Canvas canvas, Path path) {
    shape(canvas, path, stroke: IconPalette.rubberTanDark, strokeWidth: 2.5);
    shape(canvas, path, stroke: IconPalette.rubberTan, strokeWidth: 1.4);
  }
}
