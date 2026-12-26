import 'package:flutter/material.dart';

import 'icon_base.dart';

class BuaNhoPainter extends ItemIconPainter {
  const BuaNhoPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Búa nhổ đinh đặt chéo: đầu thép + càng cong trên-trái, cán nhựa cam có rãnh cầm.
    canvas.save();
    canvas.translate(23.5, 25.0);
    canvas.scale(1.12);
    canvas.rotate(0.46);
    // Thân thép nối từ đầu búa xuống cán.
    final shaft = Path()
      ..moveTo(-10.5, -6.5)
      ..lineTo(-10.5, -1.8)
      ..lineTo(3.5, -1.8)
      ..lineTo(3.5, -6.5)
      ..close();
    shape(canvas, shaft, fill: IconPalette.steel, stroke: o, strokeWidth: 1.4);
    // Đầu búa đóng đinh (trụ tròn nhỏ bên dưới-trái) & càng nhổ đinh cong (lên-trái).
    final head = Path()
      ..moveTo(-15.5, -8.5)
      ..lineTo(-10.8, -8.5)
      ..quadraticBezierTo(-9.0, -14.0, -3.5, -16.8)
      ..lineTo(-2.8, -14.5)
      ..quadraticBezierTo(-6.8, -11.5, -7.8, -6.2)
      ..lineTo(-8.8, -1.5)
      ..lineTo(-12.5, 2.0)
      ..lineTo(-15.5, 2.0)
      ..lineTo(-15.5, -1.5)
      ..lineTo(-12.8, -2.5)
      ..lineTo(-12.8, -6.2)
      ..close();
    shape(canvas, head, fill: IconPalette.steelDark, stroke: o, strokeWidth: 1.5);
    // Mặt đóng tròn phía đầu dưới.
    rr(canvas, const Rect.fromLTWH(-16.2, 0.8, 5.2, 2.6), 1.0,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.1);
    // Đường tách đôi càng nhổ đinh.
    line(canvas, const Offset(-8.8, -11.8), const Offset(-3.5, -15.6), o,
        width: 1.0);
    // Cán cầm cao su màu cam có rãnh ngang chống trượt.
    final grip = Path()
      ..moveTo(2.0, -6.8)
      ..lineTo(20.5, -8.0)
      ..quadraticBezierTo(22.5, -4.0, 20.5, 0.2)
      ..lineTo(2.0, -1.4)
      ..close();
    shape(canvas, grip,
        fill: IconPalette.vividOrange, stroke: o, strokeWidth: 1.6);
    for (var x = 5.0; x <= 18.0; x += 2.6) {
      line(canvas, Offset(x, -6.4), Offset(x - 0.6, -1.6),
          IconPalette.vividOrangeDark,
          width: 1.0);
    }
    // Lỗ treo nhỏ ở đuôi cán.
    circle(canvas, const Offset(19.2, -3.8), 0.9, fill: IconPalette.pureWhite);
    canvas.restore();
  }
}

class TuaVitPainter extends ItemIconPainter {
  const TuaVitPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Tua vít nằm ngang: trục thép mảnh bên trái có đầu bake, cán nhựa đen thon bên phải.
    // Trục kim loại bạc.
    rr(canvas, const Rect.fromLTWH(5.2, 22.6, 17.8, 2.8), 0.6,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.2);
    // Đầu mũi tua vít bake bên trái.
    shape(
      canvas,
      Path()
        ..moveTo(5.6, 22.6)
        ..lineTo(2.5, 24.0)
        ..lineTo(5.6, 25.4)
        ..close(),
      fill: IconPalette.steelDark,
      stroke: o,
      strokeWidth: 1.1,
    );
    line(canvas, const Offset(7.5, 23.4), const Offset(21.5, 23.4),
        IconPalette.pureWhite.withValues(alpha: 0.7),
        width: 0.8);
    // Cán nhựa đen nhám có eo thon đặc trưng.
    final handle = Path()
      ..moveTo(22.4, 20.2)
      ..lineTo(25.2, 20.2)
      ..quadraticBezierTo(29.0, 21.8, 32.5, 20.3)
      ..lineTo(43.2, 20.2)
      ..quadraticBezierTo(45.5, 20.5, 45.5, 24.0)
      ..quadraticBezierTo(45.5, 27.5, 43.2, 27.8)
      ..lineTo(32.5, 27.7)
      ..quadraticBezierTo(29.0, 26.2, 25.2, 27.8)
      ..lineTo(22.4, 27.8)
      ..close();
    shape(canvas, handle,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.6);
    // Sống phản sáng chạy dọc cán.
    line(canvas, const Offset(25.0, 22.2), const Offset(43.0, 22.2),
        IconPalette.slate,
        width: 1.2);
    line(canvas, const Offset(25.0, 25.8), const Offset(43.0, 25.8),
        const Color(0xFF211F1E),
        width: 1.0);
  }
}

class NenPainter extends ItemIconPainter {
  const NenPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Cây nến trụ to màu trắng kem nhìn hơi chếch từ trên xuống, thấy lòng sáp lõm và ngọn lửa sáng.
    // Hào quang ấm nhẹ quanh ngọn lửa.
    circle(canvas, const Offset(24, 13.5), 11.0,
        fill: IconPalette.foamYellow.withValues(alpha: 0.35));
    // Thân trụ sáp trắng hơi thuôn xuống dưới.
    final body = Path()
      ..moveTo(10.5, 22.0)
      ..lineTo(13.2, 42.5)
      ..quadraticBezierTo(24, 45.5, 34.8, 42.5)
      ..lineTo(37.5, 22.0)
      ..close();
    shape(canvas, body,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.6);
    // Tạo khối tròn nhẹ ở cạnh phải thân nến.
    shape(
      canvas,
      Path()
        ..moveTo(29.5, 24.5)
        ..lineTo(28.5, 43.0)
        ..lineTo(34.8, 42.5)
        ..lineTo(37.5, 22.0)
        ..close(),
      fill: IconPalette.cream.withValues(alpha: 0.55),
    );
    // Mặt trên bầu dục rộng có vũng sáp chảy.
    oval(canvas, const Rect.fromLTWH(10.5, 17.0, 27.0, 10.4),
        fill: const Color(0xFFF3EFE4), stroke: o);
    oval(canvas, const Rect.fromLTWH(13.5, 18.8, 21.0, 6.8),
        fill: IconPalette.cream);
    // Bấc nến cong sẫm màu.
    line(canvas, const Offset(24, 21.8), const Offset(24.6, 17.2), o,
        width: 1.7);
    // Ngọn lửa trắng-vàng có viền cam ấm.
    shape(
      canvas,
      Path()
        ..moveTo(24.2, 6.2)
        ..quadraticBezierTo(28.8, 12.6, 24.2, 17.2)
        ..quadraticBezierTo(19.6, 12.6, 24.2, 6.2)
        ..close(),
      fill: IconPalette.vividOrange,
      stroke: o,
      strokeWidth: 1.2,
    );
    shape(
      canvas,
      Path()
        ..moveTo(24.2, 8.2)
        ..quadraticBezierTo(27.2, 12.8, 24.2, 16.4)
        ..quadraticBezierTo(21.2, 12.8, 24.2, 8.2)
        ..close(),
      fill: IconPalette.pureWhite,
    );
    // Vài hạt sáp đen nhỏ li ti như ảnh thật.
    circle(canvas, const Offset(17.5, 32.0), 0.7, fill: o);
    circle(canvas, const Offset(28.5, 37.5), 0.65, fill: o);
  }
}

class HopQuetPainter extends ItemIconPainter {
  const HopQuetPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Bật lửa ga nhựa đỏ dáng BIC: thân đỏ, chụp gió kim loại bạc, bánh xe đá lửa, nút bật đỏ.
    // Bánh xe đá lửa răng cưa phía trên.
    circle(canvas, const Offset(24.8, 7.6), 3.0,
        fill: IconPalette.slate, stroke: o, strokeWidth: 1.3);
    // Nút bấm xả ga màu đỏ bên phải.
    final lever = Path()
      ..moveTo(26.5, 9.2)
      ..lineTo(32.5, 9.2)
      ..lineTo(32.5, 11.4)
      ..lineTo(30.4, 11.4)
      ..lineTo(30.4, 13.0)
      ..lineTo(26.5, 13.0)
      ..close();
    shape(canvas, lever,
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.2);
    // Chụp bảo vệ kim loại bạc bên trái-trên.
    final hood = Path()
      ..moveTo(16.0, 13.0)
      ..lineTo(16.0, 6.8)
      ..quadraticBezierTo(19.5, 5.2, 23.6, 6.5)
      ..lineTo(25.2, 13.0)
      ..close();
    shape(canvas, hood, fill: IconPalette.steel, stroke: o, strokeWidth: 1.4);
    line(canvas, const Offset(18.0, 7.0), const Offset(18.0, 12.2),
        IconPalette.pureWhite,
        width: 1.3);
    rr(canvas, const Rect.fromLTWH(21.2, 8.8, 2.0, 2.0), 0.4,
        fill: IconPalette.charcoal);
    // Thân nhựa bật lửa màu đỏ bo cạnh.
    rr(canvas, const Rect.fromLTWH(15.8, 12.4, 16.4, 30.8), 2.8,
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.6);
    // Đổ bóng khối trụ dọc hai bên thân đỏ.
    rr(canvas, const Rect.fromLTWH(17.5, 14.0, 3.2, 27.6), 1.4,
        fill: IconPalette.pureWhite.withValues(alpha: 0.25));
    rr(canvas, const Rect.fromLTWH(28.5, 14.0, 2.6, 27.6), 1.2,
        fill: IconPalette.red.withValues(alpha: 0.35));
    // Tem bầu dục vàng nhỏ ở phần trên thân trước (gợi tem nhận diện không dùng chữ hãng).
    oval(canvas, const Rect.fromLTWH(21.2, 14.8, 7.6, 4.0),
        fill: IconPalette.foamYellow, stroke: IconPalette.pureWhite);
  }
}

class ThuongDayPainter extends ItemIconPainter {
  const ThuongDayPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Thước dây vải mềm màu trắng cuộn vòng xếp tầng, có vạch chia đen và đầu kẹp kim loại bạc.
    // Vòng trên cùng của cuộn thước xếp lồng khít trong vòng dưới.
    _tapeLoop(canvas, const Rect.fromLTWH(10.5, 9.6, 22.0, 9.2), 6.2);
    // Vòng giữa.
    _tapeLoop(canvas, const Rect.fromLTWH(7.0, 15.2, 29.0, 11.4), 6.8);
    // Đuôi dây thước trải chéo xuống phải-dưới với các vạch đo và kẹp sắt.
    final tail = Path()
      ..moveTo(35.0, 21.5)
      ..quadraticBezierTo(43.0, 24.5, 37.5, 31.8)
      ..lineTo(20.5, 42.2)
      ..lineTo(15.8, 36.8)
      ..lineTo(31.8, 26.8)
      ..quadraticBezierTo(34.5, 25.0, 32.0, 23.5)
      ..close();
    shape(canvas, tail,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.5);
    // Các vạch chia cm đen dọc mép dải đuôi.
    for (var i = 0; i <= 5; i++) {
      final t = i / 5.0;
      final bx = 18.8 + t * 14.0;
      final by = 38.6 - t * 9.0;
      final isMajor = i.isEven;
      line(
        canvas,
        Offset(bx, by),
        Offset(bx - (isMajor ? 2.4 : 1.5), by - (isMajor ? 3.2 : 2.0)),
        IconPalette.charcoal,
        width: isMajor ? 1.2 : 0.85,
      );
    }
    // Đầu kẹp kim loại bạc ở chóp thước có chấm đinh tán.
    final tip = Path()
      ..moveTo(15.8, 36.8)
      ..lineTo(20.5, 42.2)
      ..lineTo(18.2, 43.8)
      ..lineTo(13.5, 38.4)
      ..close();
    shape(canvas, tip, fill: IconPalette.steel, stroke: o, strokeWidth: 1.3);
    circle(canvas, const Offset(17.0, 40.3), 1.0, fill: IconPalette.charcoal);
  }

  void _tapeLoop(Canvas canvas, Rect topOval, double height) {
    const o = IconPalette.outline;
    final left = topOval.left;
    final right = topOval.right;
    final midY = topOval.center.dy;
    // Nửa trước của dải thước quấn tròn.
    final front = Path()
      ..moveTo(left, midY)
      ..arcToPoint(
        Offset(right, midY),
        radius: Radius.elliptical(topOval.width / 2, topOval.height / 2),
        clockwise: false,
      )
      ..lineTo(right, midY + height)
      ..arcToPoint(
        Offset(left, midY + height),
        radius: Radius.elliptical(topOval.width / 2, topOval.height / 2),
        clockwise: true,
      )
      ..close();
    // Lòng trong cuộn thước có bóng xám nhẹ.
    oval(canvas, topOval, fill: const Color(0xFFDCD8CE), stroke: o);
    shape(canvas, front,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.4);
    // Vạch chia độ đen chạy quanh mặt trước vòng thước.
    final steps = (topOval.width / 3.8).round();
    for (var i = 1; i < steps; i++) {
      final frac = i / steps;
      final x = left + frac * topOval.width;
      final arcDrop = 4 * frac * (1 - frac) * (topOval.height / 2);
      final yTop = midY + arcDrop;
      line(
        canvas,
        Offset(x, yTop + 0.3),
        Offset(x, yTop + (i.isEven ? 3.2 : 2.0)),
        IconPalette.charcoal,
        width: i.isEven ? 1.05 : 0.75,
      );
    }
  }
}

class BinhXitPainter extends ItemIconPainter {
  const BinhXitPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Bình xịt nhựa vàng ô-liu trong mờ, ống hút trong, cổ ren vàng, đầu xịt trắng, vòi & cò vàng.
    final bottle = Path()
      ..moveTo(15.2, 18.8)
      ..lineTo(24.0, 18.8)
      ..lineTo(24.0, 22.8)
      ..quadraticBezierTo(29.8, 25.0, 30.2, 29.5)
      ..lineTo(30.2, 40.5)
      ..quadraticBezierTo(19.6, 44.5, 9.0, 40.5)
      ..lineTo(9.0, 29.5)
      ..quadraticBezierTo(9.4, 25.0, 15.2, 22.8)
      ..close();
    shape(canvas, bottle,
        fill: IconPalette.sprayYellow, stroke: o, strokeWidth: 1.6);
    // Ống hút nhựa vàng nhạt bên trong thân bình.
    line(canvas, const Offset(19.4, 19.2), const Offset(12.2, 40.2),
        IconPalette.wipeYellow,
        width: 2.3);
    circle(canvas, const Offset(12.0, 40.2), 1.4,
        fill: IconPalette.wipeYellow, stroke: IconPalette.sprayYellowDark, strokeWidth: 0.7);
    // Mực nước nhẹ phía dưới + bóng sáng đứng.
    shape(
      canvas,
      Path()
        ..moveTo(9.8, 32.5)
        ..lineTo(29.4, 32.5)
        ..lineTo(29.4, 40.2)
        ..quadraticBezierTo(19.6, 43.6, 9.8, 40.2)
        ..close(),
      fill: IconPalette.sprayYellowDark.withValues(alpha: 0.25),
    );
    line(canvas, const Offset(27.0, 28.5), const Offset(27.0, 39.2),
        IconPalette.pureWhite.withValues(alpha: 0.55),
        width: 1.5);
    // Cổ vặn có gân màu vàng tươi.
    rr(canvas, const Rect.fromLTWH(14.5, 14.6, 10.2, 4.8), 1.0,
        fill: IconPalette.sprayYellowBright, stroke: o, strokeWidth: 1.4);
    for (var x = 16.5; x <= 22.8; x += 2.1) {
      line(canvas, Offset(x, 15.1), Offset(x, 18.8),
          IconPalette.sprayYellowDark,
          width: 0.8);
    }
    // Cò bóp nhựa vàng tươi xéo xuống bên phải.
    final trigger = Path()
      ..moveTo(27.5, 10.2)
      ..lineTo(31.8, 10.6)
      ..lineTo(39.0, 20.6)
      ..lineTo(36.2, 22.2)
      ..lineTo(27.5, 13.5)
      ..close();
    shape(canvas, trigger,
        fill: IconPalette.sprayYellowBright, stroke: o, strokeWidth: 1.4);
    // Vòi phun hình trụ nhỏ màu vàng ở mũi phải.
    rr(canvas, const Rect.fromLTWH(29.5, 6.2, 4.4, 4.0), 0.9,
        fill: IconPalette.sprayYellowBright, stroke: o, strokeWidth: 1.3);
    // Đầu xịt nhựa trắng cong có đuôi gác tay bên trái.
    final head = Path()
      ..moveTo(15.2, 14.6)
      ..lineTo(15.2, 11.2)
      ..lineTo(8.5, 7.6)
      ..lineTo(12.2, 6.5)
      ..lineTo(18.5, 5.2)
      ..lineTo(30.2, 5.2)
      ..lineTo(30.2, 10.6)
      ..lineTo(24.0, 12.2)
      ..lineTo(24.0, 14.6)
      ..close();
    shape(canvas, head,
        fill: IconPalette.pureWhite, stroke: o, strokeWidth: 1.6);
    line(canvas, const Offset(16.0, 13.0), const Offset(23.2, 13.0),
        IconPalette.steel,
        width: 1.0);
  }
}
