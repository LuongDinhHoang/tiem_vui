import 'package:flutter/material.dart';

import 'icon_base.dart';

class AoMuaPainter extends ItemIconPainter {
  const AoMuaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Áo mưa có mũ màu vàng: tay áo xuôi tự nhiên, mũ mở thấy lòng tối bên trong, nẹp cúc bấm.
    final coat = Path()
      ..moveTo(16.0, 14.2)
      ..quadraticBezierTo(11.5, 15.2, 8.6, 20.4)
      ..lineTo(4.8, 30.8)
      ..quadraticBezierTo(7.4, 33.0, 10.6, 31.8)
      ..lineTo(13.2, 26.2)
      ..lineTo(11.4, 41.2)
      ..quadraticBezierTo(24.0, 44.4, 36.6, 41.2)
      ..lineTo(34.8, 26.2)
      ..lineTo(37.4, 31.8)
      ..quadraticBezierTo(40.6, 33.0, 43.2, 30.8)
      ..lineTo(39.4, 20.4)
      ..quadraticBezierTo(36.5, 15.2, 32.0, 14.2)
      ..close();
    shape(canvas, coat, fill: IconPalette.emerald);
    // Tạo khối bóng nhẹ hai bên tay và sườn áo.
    shape(
      canvas,
      Path()
        ..moveTo(13.2, 26.2)
        ..lineTo(11.4, 41.2)
        ..lineTo(16.5, 42.4)
        ..lineTo(16.5, 21.0)
        ..close(),
      fill: IconPalette.spongeGreenDark.withValues(alpha: 0.32),
    );
    shape(
      canvas,
      Path()
        ..moveTo(34.8, 26.2)
        ..lineTo(36.6, 41.2)
        ..lineTo(31.5, 42.4)
        ..lineTo(31.5, 21.0)
        ..close(),
      fill: IconPalette.spongeGreenDark.withValues(alpha: 0.32),
    );
    // Đường may tách tay áo và viền ngoài sắc nét.
    line(canvas, const Offset(15.2, 19.8), const Offset(13.2, 26.2), o,
        width: 1.3);
    line(canvas, const Offset(32.8, 19.8), const Offset(34.8, 26.2), o,
        width: 1.3);
    shape(canvas, coat, stroke: o, strokeWidth: 1.6);

    // Nẹp khuy dọc giữa thân + 3 cúc bấm tròn trắng-viền nâu.
    rr(canvas, const Rect.fromLTWH(22.2, 18.0, 3.6, 24.4), 0.6,
        fill: IconPalette.spongeGreenDark.withValues(alpha: 0.25));
    line(canvas, const Offset(24.0, 18.0), const Offset(24.0, 42.6), o,
        width: 1.3);
    for (final y in const [22.8, 29.0, 35.2]) {
      circle(canvas, Offset(24.0, y), 1.35,
          fill: IconPalette.pureWhite, stroke: o, strokeWidth: 0.9);
    }

    // Mũ liền phía trên: vành mũ xanh + khoang tối bên trong để nhìn rõ là mũ trùm đầu.
    final hood = Path()
      ..moveTo(15.2, 15.8)
      ..quadraticBezierTo(15.4, 4.5, 24.0, 4.2)
      ..quadraticBezierTo(32.6, 4.5, 32.8, 15.8)
      ..quadraticBezierTo(28.5, 18.6, 24.0, 18.6)
      ..quadraticBezierTo(19.5, 18.6, 15.2, 15.8)
      ..close();
    shape(canvas, hood,
        fill: IconPalette.emerald, stroke: o, strokeWidth: 1.6);
    // Lòng mũ tối bên trong tạo chiều sâu thực tế.
    shape(
      canvas,
      Path()
        ..moveTo(18.0, 15.2)
        ..quadraticBezierTo(18.4, 7.2, 24.0, 7.0)
        ..quadraticBezierTo(29.6, 7.2, 30.0, 15.2)
        ..quadraticBezierTo(24.0, 18.2, 18.0, 15.2)
        ..close(),
      fill: IconPalette.spongeGreenDark.withValues(alpha: 0.9),
      stroke: o,
      strokeWidth: 1.2,
    );
    // Dây rút nhỏ ở hai bên cổ áo.
    line(canvas, const Offset(19.2, 17.4), const Offset(18.5, 23.2), o,
        width: 1.0);
    line(canvas, const Offset(28.8, 17.4), const Offset(29.5, 23.2), o,
        width: 1.0);
    circle(canvas, const Offset(18.4, 23.8), 1.1,
        fill: IconPalette.emerald, stroke: o, strokeWidth: 0.9);
    circle(canvas, const Offset(29.6, 23.8), 1.1,
        fill: IconPalette.emerald, stroke: o, strokeWidth: 0.9);
    // Phản quang bóng trên vai áo mưa.
    shape(
      canvas,
      Path()
        ..moveTo(14.5, 16.5)
        ..quadraticBezierTo(10.8, 18.5, 8.6, 24.0),
      stroke: IconPalette.pureWhite.withValues(alpha: 0.55),
      strokeWidth: 1.5,
    );
  }
}

class OCheMuaPainter extends ItemIconPainter {
  const OCheMuaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Ô che mưa mở cổ điển nhìn hơi nghiêng: tán vòm đỏ-kem chia múi rõ, cán cong gỗ.
    canvas.save();
    canvas.translate(24, 25);
    canvas.rotate(-0.12);

    // Chóp kim loại nhỏ trên đỉnh tán ô.
    rr(canvas, const Rect.fromLTWH(-1.2, -20.5, 2.4, 4.2), 1.0,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.2);

    // Thân trục ô chạy từ lòng tán xuống tay cầm móc gỗ.
    line(canvas, const Offset(0, -1.5), const Offset(0, 13.5), o, width: 2.3);
    // Tay cầm chữ J bằng gỗ nâu ấm.
    shape(
      canvas,
      Path()
        ..moveTo(0, 12.2)
        ..lineTo(0, 15.8)
        ..arcToPoint(
          const Offset(-7.2, 15.8),
          radius: const Radius.circular(3.6),
          clockwise: true,
        ),
      stroke: o,
      strokeWidth: 4.4,
    );
    shape(
      canvas,
      Path()
        ..moveTo(0, 12.2)
        ..lineTo(0, 15.8)
        ..arcToPoint(
          const Offset(-7.2, 15.8),
          radius: const Radius.circular(3.6),
          clockwise: true,
        ),
      stroke: IconPalette.brown,
      strokeWidth: 2.3,
    );

    // Tán ô chính dạng vòm rộng có 4 múi vỏ sò.
    final canopy = Path()
      ..moveTo(-19.5, 1.5)
      ..quadraticBezierTo(-17.5, -15.5, 0, -16.8)
      ..quadraticBezierTo(17.5, -15.5, 19.5, 1.5)
      ..quadraticBezierTo(14.5, -2.5, 9.8, 1.5)
      ..quadraticBezierTo(4.9, -2.5, 0, 1.5)
      ..quadraticBezierTo(-4.9, -2.5, -9.8, 1.5)
      ..quadraticBezierTo(-14.5, -2.5, -19.5, 1.5)
      ..close();
    shape(canvas, canopy, fill: IconPalette.royalBlue);

    // Hai múi xen kẽ màu trắng kem tạo độ tương phản rõ như ô thực tế.
    final panelLeft = Path()
      ..moveTo(-9.8, 1.5)
      ..quadraticBezierTo(-10.2, -11.5, 0, -16.8)
      ..quadraticBezierTo(-3.2, -10.5, 0, 1.5)
      ..quadraticBezierTo(-4.9, -2.5, -9.8, 1.5)
      ..close();
    shape(canvas, panelLeft, fill: IconPalette.pureWhite);

    final panelRight = Path()
      ..moveTo(9.8, 1.5)
      ..quadraticBezierTo(14.5, -2.5, 19.5, 1.5)
      ..quadraticBezierTo(17.5, -15.5, 0, -16.8)
      ..quadraticBezierTo(10.2, -11.5, 9.8, 1.5)
      ..close();
    shape(canvas, panelRight, fill: IconPalette.pureWhite);

    // Đường nan ô + bóng nhẹ mặt trong tán.
    shape(
      canvas,
      Path()
        ..moveTo(0, -16.8)
        ..quadraticBezierTo(-10.2, -11.5, -9.8, 1.5),
      stroke: o,
      strokeWidth: 1.2,
    );
    shape(
      canvas,
      Path()
        ..moveTo(0, -16.8)
        ..quadraticBezierTo(10.2, -11.5, 9.8, 1.5),
      stroke: o,
      strokeWidth: 1.2,
    );
    line(canvas, const Offset(0, -16.8), const Offset(0, 1.5), o, width: 1.2);
    // Viền ngoài sắc nét.
    shape(canvas, canopy, stroke: o, strokeWidth: 1.6);
    // Ánh sáng cong nhỏ ở đỉnh trái.
    shape(
      canvas,
      Path()
        ..moveTo(-13.2, -8.5)
        ..quadraticBezierTo(-9.5, -13.0, -4.8, -14.2),
      stroke: IconPalette.pureWhite.withValues(alpha: 0.72),
      strokeWidth: 1.5,
    );
    // Nút chốt đỉnh ô.
    circle(canvas, const Offset(0, -16.8), 1.4,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.0);
    canvas.restore();
  }
}

class UngCaoSuPainter extends ItemIconPainter {
  const UngCaoSuPainter();
  @override
  void draw(Canvas canvas) {
    // Đôi ủng cao su dáng thật nhìn nghiêng 3/4 so le nhau, cổ bo viền, gót và đế răng cưa dày.
    // Chiếc sau hơi lùi lên-trái tạo chiều sâu.
    _drawBoot(
      canvas,
      dx: -4.5,
      dy: -2.0,
      fill: IconPalette.spongeGreenDark,
      trim: const Color(0xFF1E572E),
      sole: IconPalette.charcoal,
      shine: false,
    );
    // Chiếc trước nổi bật ở giữa-phải.
    _drawBoot(
      canvas,
      dx: 3.5,
      dy: 2.0,
      fill: IconPalette.spongeGreen,
      trim: IconPalette.spongeGreenDark,
      sole: IconPalette.charcoal,
      shine: true,
    );
  }

  void _drawBoot(
    Canvas canvas, {
    required double dx,
    required double dy,
    required Color fill,
    required Color trim,
    required Color sole,
    required bool shine,
  }) {
    const o = IconPalette.outline;
    canvas.save();
    canvas.translate(dx, dy);

    final body = Path()
      ..moveTo(14.0, 9.5)
      ..lineTo(25.8, 10.6)
      ..lineTo(24.8, 25.0)
      ..quadraticBezierTo(25.0, 27.8, 31.8, 29.2)
      ..quadraticBezierTo(38.0, 30.8, 37.8, 34.4)
      ..quadraticBezierTo(37.6, 36.2, 34.0, 36.4)
      ..lineTo(13.0, 36.4)
      ..quadraticBezierTo(11.6, 33.0, 13.0, 27.5)
      ..close();
    shape(canvas, body, fill: fill, stroke: o, strokeWidth: 1.6);

    // Mép cổ ủng bo tròn dày + miếng gia cường mũi/gót.
    rr(canvas, const Rect.fromLTWH(13.0, 8.2, 13.6, 3.0), 1.4,
        fill: trim, stroke: o, strokeWidth: 1.3);
    // Đế cao su đen có gót và rãnh răng cưa chống trượt.
    final solePath = Path()
      ..moveTo(12.2, 35.8)
      ..lineTo(37.4, 35.8)
      ..lineTo(36.8, 38.8)
      ..lineTo(33.5, 38.8)
      ..lineTo(33.0, 37.6)
      ..lineTo(29.8, 37.6)
      ..lineTo(29.3, 38.8)
      ..lineTo(25.5, 38.8)
      ..lineTo(24.8, 37.4)
      ..lineTo(21.2, 37.4)
      ..lineTo(20.6, 39.2)
      ..lineTo(12.4, 39.2)
      ..close();
    shape(canvas, solePath, fill: sole, stroke: o, strokeWidth: 1.3);

    if (shine) {
      // Vệt bóng đặc trưng trên thân ủng cao su.
      line(canvas, const Offset(16.8, 14.0), const Offset(16.2, 26.8),
          IconPalette.pureWhite.withValues(alpha: 0.62),
          width: 2.0);
      shape(
        canvas,
        Path()
          ..moveTo(27.8, 30.8)
          ..quadraticBezierTo(32.5, 31.4, 35.2, 33.4),
        stroke: IconPalette.pureWhite.withValues(alpha: 0.58),
        strokeWidth: 1.6,
      );
      // Gân chữ V nhẹ ở cổ chân uốn cong.
      shape(
        canvas,
        Path()
          ..moveTo(21.8, 27.6)
          ..quadraticBezierTo(24.5, 29.2, 27.2, 27.8),
        stroke: trim.withValues(alpha: 0.6),
        strokeWidth: 1.0,
      );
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
    // Pin tiểu AAA nằm ngang màu tím, cực (+) bạc bên trái, dải nhãn trắng trơn (không in thương hiệu).
    // Nút cực dương bên trái.
    rr(canvas, const Rect.fromLTWH(3.0, 20.5, 3.8, 7.0), 1.4,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.4);
    // Thân trụ pin màu tím.
    rr(canvas, const Rect.fromLTWH(6.2, 14.5, 36.8, 19.0), 2.5,
        fill: IconPalette.purple, stroke: o, strokeWidth: 1.7);
    // Đuôi cực âm bạc bên phải.
    rr(canvas, const Rect.fromLTWH(41.2, 15.2, 2.2, 17.6), 0.9,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.0);
    // Ánh sáng trụ ngang phía trên thân pin.
    rr(canvas, const Rect.fromLTWH(7.4, 16.0, 32.8, 4.0), 1.5,
        fill: IconPalette.deepPurple.withValues(alpha: 0.45));
    // Bóng tối phía dưới tạo độ tròn trụ.
    rr(canvas, const Rect.fromLTWH(7.4, 29.0, 32.8, 3.5), 1.5,
        fill: IconPalette.deepPurple.withValues(alpha: 0.6));
    // Dải nhãn trắng trơn giữa thân.
    rr(canvas, const Rect.fromLTWH(15.0, 16.6, 20.0, 14.8), 1.0,
        fill: IconPalette.pureWhite.withValues(alpha: 0.92));
    // Dấu (+) nhỏ in trên nhãn.
    line(canvas, const Offset(20.5, 24.0), const Offset(29.5, 24.0),
        IconPalette.purple, width: 2.2);
    line(canvas, const Offset(25.0, 19.5), const Offset(25.0, 28.5),
        IconPalette.purple, width: 2.2);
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
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.4);
    shape(canvas, lid,
        fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.6);
    // Tai kéo nắp trước hơi cụp xuống giống ảnh thực tế.
    shape(
      canvas,
      Path()
        ..moveTo(19.0, 22.8)
        ..quadraticBezierTo(24, 29.0, 29.0, 22.8)
        ..close(),
      fill: IconPalette.brightRed,
      stroke: o,
      strokeWidth: 1.4,
    );
    // Tai nhỏ hai bên nắp.
    circle(canvas, const Offset(5.6, 18.6), 1.5,
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.2);
    circle(canvas, const Offset(42.4, 18.6), 1.5,
        fill: IconPalette.brightRed, stroke: o, strokeWidth: 1.2);
    // Rãnh lõm phía trên nắp.
    shape(
      canvas,
      Path()
        ..moveTo(11.6, 16.2)
        ..quadraticBezierTo(24, 13.0, 36.4, 16.2)
        ..lineTo(35.0, 19.0)
        ..quadraticBezierTo(24, 22.2, 13.0, 19.0)
        ..close(),
      stroke: IconPalette.slate,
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
    // Kẹp nhựa cài miệng túi: thanh ngang dài màu trắng-xanh nhạt, hàm răng cưa
    // phía dưới để kẹp chặt miệng túi, gân dọc thân, lỗ móc treo bên trái, chốt bản lề phải.
    // Bóng đổ tạo cảm giác miếng nhựa nổi.
    canvas.save();
    canvas.translate(1.0, 1.6);
    rr(canvas, const Rect.fromLTWH(6, 16.5, 36, 15), 3.5,
        fill: IconPalette.steelDark.withValues(alpha: 0.32));
    canvas.restore();

    // Hàm răng cưa phía dưới thân kẹp (vẽ trước để thân đè lên phần trên).
    final jaw = Path()
      ..moveTo(7.8, 26.5)
      ..lineTo(40.2, 26.5)
      ..lineTo(40.2, 29.8);
    for (var x = 40.2; x > 7.8; x -= 3.0) {
      jaw
        ..lineTo(x - 1.5, 32.6)
        ..lineTo(x - 3.0, 29.8);
    }
    jaw
      ..lineTo(7.8, 32.6)
      ..close();
    shape(canvas, jaw, fill: const Color(0xFFE2E6EA), stroke: o, strokeWidth: 1.3);

    // Thân kẹp chính dạng thanh ngang bo tròn màu trắng xanh nhạt.
    rr(canvas, const Rect.fromLTWH(6, 16.0, 36, 11.5), 3.2,
        fill: const Color(0xFFF1F3F5), stroke: o, strokeWidth: 1.6);
    // Phản quang sáng trên đỉnh thân.
    rr(canvas, const Rect.fromLTWH(8, 17.4, 32, 3.2), 1.8,
        fill: IconPalette.pureWhite.withValues(alpha: 0.9));
    // Gân dọc chạy suốt thân kẹp.
    line(canvas, const Offset(9.5, 22.6), const Offset(38.5, 22.6),
        IconPalette.steelDark.withValues(alpha: 0.45), width: 1.0);
    line(canvas, const Offset(9.5, 24.8), const Offset(38.5, 24.8),
        IconPalette.steelDark.withValues(alpha: 0.3), width: 0.9);
    // Lỗ móc treo nhỏ ở đầu trái.
    oval(canvas, const Rect.fromLTWH(8.6, 19.9, 2.6, 5.0),
        fill: const Color(0xFFC9CFD4), stroke: o);
    oval(canvas, const Rect.fromLTWH(9.5, 21.2, 0.9, 2.4), fill: o);
    // Chốt bản lề tròn ở đầu phải.
    circle(canvas, const Offset(36.6, 21.8), 1.7,
        fill: IconPalette.steel, stroke: o, strokeWidth: 1.0);
    circle(canvas, const Offset(36.6, 21.8), 0.7, fill: o);
  }
}
