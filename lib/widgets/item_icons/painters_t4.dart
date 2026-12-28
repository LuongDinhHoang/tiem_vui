import 'package:flutter/material.dart';

import 'icon_base.dart';

class NonLaPainter extends ItemIconPainter {
  const NonLaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Nón lá: chóp nón vành rộng cong, gân lá chạy từ đỉnh xuống vành.
    final cone = Path()
      ..moveTo(24, 6)
      ..quadraticBezierTo(17, 16, 7, 30)
      ..quadraticBezierTo(24, 33.5, 41, 30)
      ..quadraticBezierTo(31, 16, 24, 6)
      ..close();
    shape(canvas, cone, fill: IconPalette.straw, stroke: o, strokeWidth: 1.6);
    // Gân lá toả từ đỉnh xuống vành.
    for (final dx in const [-14.0, -7.0, 0.0, 7.0, 14.0]) {
      shape(
        canvas,
        Path()
          ..moveTo(24, 8.5)
          ..quadraticBezierTo(24 + dx * 0.5, 18, 24 + dx, 30),
        stroke: IconPalette.wood.withValues(alpha: 0.5),
        strokeWidth: 1.0,
      );
    }
    // Vành nón đậm hơn.
    shape(
      canvas,
      Path()
        ..moveTo(7, 30)
        ..quadraticBezierTo(24, 33.5, 41, 30),
      stroke: IconPalette.wood,
      strokeWidth: 2.2,
    );
    // Ánh sáng trên chóp.
    shape(
      canvas,
      Path()
        ..moveTo(23, 9.5)
        ..quadraticBezierTo(16, 16.5, 10, 26),
      stroke: IconPalette.pureWhite.withValues(alpha: 0.5),
      strokeWidth: 1.4,
    );
  }
}

class GuocMocPainter extends ItemIconPainter {
  const GuocMocPainter();
  @override
  void draw(Canvas canvas) {
    _clog(canvas, 0.0, IconPalette.wood, IconPalette.darkBrown, 0.0);
    _clog(canvas, 0.0, IconPalette.straw, IconPalette.wood, 11.0);
  }

  void _clog(Canvas canvas, double dx, Color wood, Color shade, double shift) {
    const o = IconPalette.outline;
    canvas.save();
    canvas.translate(shift, 0);
    // Đế guốc dày.
    rr(canvas, Rect.fromLTWH(4 + dx, 30, 15, 5.5), 2.6,
        fill: shade, stroke: o, strokeWidth: 1.4);
    // Mũi guốc (phần gỗ cong che mũi chân).
    final upper = Path()
      ..moveTo(5.5 + dx, 30)
      ..quadraticBezierTo(6.5 + dx, 21.5, 11.5 + dx, 21.5)
      ..quadraticBezierTo(16.5 + dx, 21.5, 17.5 + dx, 30)
      ..close();
    shape(canvas, upper, fill: wood, stroke: o, strokeWidth: 1.4);
    // Khoét lòng guốc.
    oval(canvas, Rect.fromLTWH(8 + dx, 26, 7, 3),
        fill: shade.withValues(alpha: 0.55));
    // Gót gỗ.
    rr(canvas, Rect.fromLTWH(5.5 + dx, 34, 4.5, 3.5), 1,
        fill: shade, stroke: o, strokeWidth: 1.1);
    // Phản sáng.
    line(canvas, Offset(8.5 + dx, 24), Offset(8.5 + dx, 30),
        IconPalette.pureWhite.withValues(alpha: 0.4), width: 1.0);
    canvas.restore();
  }
}

class ChoiDotPainter extends ItemIconPainter {
  const ChoiDotPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Chổi đót: cán gỗ dài, buộc dây đỏ, chùm rơm xoè phía dưới.
    rr(canvas, const Rect.fromLTWH(22.5, 3, 3.6, 22), 1.8,
        fill: IconPalette.wood, stroke: o, strokeWidth: 1.3);
    // Bó rơm xoè rộng.
    final straw = Path()
      ..moveTo(20, 19)
      ..lineTo(28, 19)
      ..quadraticBezierTo(39, 31, 41, 43)
      ..quadraticBezierTo(24, 46.5, 7, 43)
      ..quadraticBezierTo(9, 31, 20, 19)
      ..close();
    shape(canvas, straw, fill: IconPalette.straw, stroke: o, strokeWidth: 1.5);
    // Sợi rơm toả.
    for (final dx in const [-13.0, -7.0, 0.0, 7.0, 13.0]) {
      line(canvas, Offset(24 + dx * 0.35, 21), Offset(24 + dx, 42.5),
          IconPalette.wood.withValues(alpha: 0.45), width: 0.9);
    }
    // Dây buộc đỏ.
    rr(canvas, const Rect.fromLTWH(18, 16.5, 12, 4.5), 1.6,
        fill: IconPalette.red, stroke: o, strokeWidth: 1.3);
  }
}

class RoTrePainter extends ItemIconPainter {
  const RoTrePainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Rổ tre đan thưa hình khay tròn nông.
    oval(canvas, const Rect.fromLTWH(6, 17, 36, 21),
        fill: IconPalette.straw, stroke: o);
    // Lòng rổ trũng (nhìn thấy đáy).
    oval(canvas, const Rect.fromLTWH(10.5, 20.5, 27, 13.5),
        fill: IconPalette.beige, stroke: IconPalette.wood);
    // Nan đan đồng tâm.
    ring(canvas, const Rect.fromLTWH(13, 22, 22, 10.5),
        IconPalette.wood.withValues(alpha: 0.6),
        width: 1.1);
    ring(canvas, const Rect.fromLTWH(16, 23.5, 16, 7.5),
        IconPalette.wood.withValues(alpha: 0.55),
        width: 1.0);
    // Nan toả.
    for (final dx in const [-9.0, -4.5, 0.0, 4.5, 9.0]) {
      line(canvas, Offset(24, 21), Offset(24 + dx, 33.5),
          IconPalette.wood.withValues(alpha: 0.4), width: 0.9);
    }
    // Viền miệng rổ sáng.
    ring(canvas, const Rect.fromLTWH(6, 17, 36, 21),
        IconPalette.pureWhite.withValues(alpha: 0.5),
        width: 1.5);
  }
}

class GaoDuaPainter extends ItemIconPainter {
  const GaoDuaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Gáo dừa: cán gỗ nhạt chéo + gáo là nửa vỏ dừa nâu.
    // Cán gỗ.
    line(canvas, const Offset(38, 10), const Offset(20, 27), o, width: 4.6);
    line(canvas, const Offset(38, 10), const Offset(20, 27),
        IconPalette.beige, width: 2.6);
    // Gáo (nửa vỏ dừa).
    final bowl = Path()
      ..moveTo(8, 27)
      ..lineTo(30, 27)
      ..quadraticBezierTo(29, 41, 19, 42)
      ..quadraticBezierTo(9, 41, 8, 27)
      ..close();
    shape(canvas, bowl, fill: IconPalette.darkBrown, stroke: o, strokeWidth: 1.6);
    // Lòng gáo sáng hơn.
    oval(canvas, const Rect.fromLTWH(9.5, 27, 19, 5),
        fill: IconPalette.brown.withValues(alpha: 0.8));
    // Vân vỏ dừa.
    line(canvas, const Offset(13, 33), const Offset(25, 33),
        IconPalette.brown.withValues(alpha: 0.5), width: 0.9);
    line(canvas, const Offset(15, 37), const Offset(23, 37),
        IconPalette.brown.withValues(alpha: 0.4), width: 0.8);
  }
}

class DenDauPainter extends ItemIconPainter {
  const DenDauPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Đèn dầu: bầu dầu thuỷ tinh màu hổ phách, cổ đồng, ống khói thuỷ tinh cao.
    // Bầu dầu (bóng đèn phía dưới).
    final font = Path()
      ..moveTo(17, 28)
      ..quadraticBezierTo(13, 34, 17, 40)
      ..quadraticBezierTo(24, 43.5, 31, 40)
      ..quadraticBezierTo(35, 34, 31, 28)
      ..close();
    shape(canvas, font,
        fill: IconPalette.amber.withValues(alpha: 0.85),
        stroke: o,
        strokeWidth: 1.6);
    // Dầu bên trong.
    oval(canvas, const Rect.fromLTWH(17.5, 33, 13, 7),
        fill: IconPalette.deepOrange.withValues(alpha: 0.55));
    // Cổ đồng (burner).
    rr(canvas, const Rect.fromLTWH(17, 23.5, 14, 5), 1.5,
        fill: IconPalette.yellow, stroke: o, strokeWidth: 1.4);
    // Núm vặn bấc.
    circle(canvas, const Offset(32, 26), 1.9,
        fill: IconPalette.steel, stroke: o, strokeWidth: 0.9);
    // Ống khói thuỷ tinh cao.
    final chimney = Path()
      ..moveTo(19, 23.5)
      ..lineTo(18.2, 9)
      ..quadraticBezierTo(18, 6.5, 24, 6.5)
      ..quadraticBezierTo(30, 6.5, 29.8, 9)
      ..lineTo(29, 23.5)
      ..close();
    shape(canvas, chimney,
        fill: IconPalette.skyBlue.withValues(alpha: 0.22),
        stroke: o,
        strokeWidth: 1.4);
    // Ánh sáng ống khói.
    line(canvas, const Offset(21, 21), const Offset(20.6, 9),
        IconPalette.pureWhite.withValues(alpha: 0.6), width: 1.3);
  }
}

class BanUiThanPainter extends ItemIconPainter {
  const BanUiThanPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Bàn ủi than: đế gang đen hình thuyền nhọn mũi, tay cầm gỗ vòng cung.
    // Tay cầm gỗ.
    shape(
      canvas,
      Path()
        ..moveTo(15, 27)
        ..quadraticBezierTo(17.5, 12, 24, 12)
        ..quadraticBezierTo(30.5, 12, 33, 27),
      stroke: o,
      strokeWidth: 4.4,
    );
    shape(
      canvas,
      Path()
        ..moveTo(15, 27)
        ..quadraticBezierTo(17.5, 12, 24, 12)
        ..quadraticBezierTo(30.5, 12, 33, 27),
      stroke: IconPalette.wood,
      strokeWidth: 2.4,
    );
    circle(canvas, const Offset(24, 11), 2.0,
        fill: IconPalette.wood, stroke: o, strokeWidth: 1.1);
    // Đế gang thuyền nhọn mũi về bên phải.
    final base = Path()
      ..moveTo(9, 28)
      ..lineTo(37, 28)
      ..quadraticBezierTo(43, 29.5, 40.5, 32.5)
      ..quadraticBezierTo(37, 37, 29, 37.5)
      ..lineTo(11.5, 37.5)
      ..quadraticBezierTo(7, 34, 9, 28)
      ..close();
    shape(canvas, base, fill: IconPalette.charcoal, stroke: o, strokeWidth: 1.6);
    // Phản sáng kim loại.
    line(canvas, const Offset(13, 31.5), const Offset(34, 31.5),
        IconPalette.slate, width: 1.3);
    // Lỗ thông hơi.
    circle(canvas, const Offset(18, 33.5), 1.3,
        fill: IconPalette.steelDark, stroke: o, strokeWidth: 0.8);
  }
}

class AmSanhPainter extends ItemIconPainter {
  const AmSanhPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Ấm sành nâu: thân tròn bè, nắp, vòi và quai.
    // Quai (vòng bên trái).
    shape(
      canvas,
      Path()
        ..moveTo(13, 27)
        ..quadraticBezierTo(4, 26, 6, 33)
        ..quadraticBezierTo(8, 38, 14, 34),
      stroke: o,
      strokeWidth: 3.4,
    );
    shape(
      canvas,
      Path()
        ..moveTo(13, 27)
        ..quadraticBezierTo(4, 26, 6, 33)
        ..quadraticBezierTo(8, 38, 14, 34),
      stroke: IconPalette.brown,
      strokeWidth: 1.8,
    );
    // Thân ấm.
    oval(canvas, const Rect.fromLTWH(11, 22, 27, 19),
        fill: IconPalette.brown, stroke: o);
    // Vòi (bên phải).
    final spout = Path()
      ..moveTo(34, 27)
      ..quadraticBezierTo(42, 23, 43, 18)
      ..lineTo(39.5, 17)
      ..quadraticBezierTo(38, 23, 32.5, 30)
      ..close();
    shape(canvas, spout, fill: IconPalette.brown, stroke: o, strokeWidth: 1.4);
    // Nắp.
    rr(canvas, const Rect.fromLTWH(18, 18, 13, 6), 3,
        fill: IconPalette.darkBrown, stroke: o, strokeWidth: 1.3);
    circle(canvas, const Offset(24.5, 17), 2.0,
        fill: IconPalette.darkBrown, stroke: o, strokeWidth: 1.0);
    // Men sáng.
    shape(
      canvas,
      Path()
        ..moveTo(16, 27)
        ..quadraticBezierTo(15, 34, 19, 38),
      stroke: IconPalette.pureWhite.withValues(alpha: 0.4),
      strokeWidth: 1.6,
    );
  }
}

class CanDiaPainter extends ItemIconPainter {
  const CanDiaPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    const brass = IconPalette.yellow;
    // Cân đĩa đồng: đế, trụ đứng, đòn ngang, hai đĩa treo hai bên.
    // Đế.
    shape(
      canvas,
      Path()
        ..moveTo(17, 41)
        ..lineTo(31, 41)
        ..lineTo(28, 44.5)
        ..lineTo(20, 44.5)
        ..close(),
      fill: brass,
      stroke: o,
      strokeWidth: 1.4,
    );
    // Trụ đứng.
    line(canvas, const Offset(24, 15), const Offset(24, 42), o, width: 3.2);
    line(canvas, const Offset(24, 15), const Offset(24, 42), brass, width: 1.8);
    // Đòn ngang.
    line(canvas, const Offset(8, 15), const Offset(40, 15), o, width: 3.0);
    line(canvas, const Offset(8, 15), const Offset(40, 15), brass, width: 1.6);
    // Núm đỉnh.
    circle(canvas, const Offset(24, 13.5), 2.0, fill: brass, stroke: o, strokeWidth: 1.0);
    // Dây treo + đĩa trái.
    line(canvas, const Offset(9, 15), const Offset(7, 22), o, width: 1.0);
    line(canvas, const Offset(9, 15), const Offset(13, 22), o, width: 1.0);
    oval(canvas, const Rect.fromLTWH(3, 22, 14, 6), fill: IconPalette.steel, stroke: o);
    // Dây treo + đĩa phải.
    line(canvas, const Offset(39, 15), const Offset(35, 22), o, width: 1.0);
    line(canvas, const Offset(39, 15), const Offset(41, 22), o, width: 1.0);
    oval(canvas, const Rect.fromLTWH(31, 22, 14, 6), fill: IconPalette.steel, stroke: o);
  }
}

class QuatMoPainter extends ItemIconPainter {
  const QuatMoPainter();
  @override
  void draw(Canvas canvas) {
    const o = IconPalette.outline;
    // Quạt mo: lá cọ xoè hình tim + cán ngắn.
    // Cán.
    rr(canvas, const Rect.fromLTWH(22, 36, 4, 8), 1.6,
        fill: IconPalette.wood, stroke: o, strokeWidth: 1.3);
    // Lá quạt.
    final blade = Path()
      ..moveTo(24, 9)
      ..quadraticBezierTo(40, 13, 38, 28)
      ..quadraticBezierTo(31, 35, 24, 37)
      ..quadraticBezierTo(17, 35, 10, 28)
      ..quadraticBezierTo(8, 13, 24, 9)
      ..close();
    shape(canvas, blade, fill: IconPalette.straw, stroke: o, strokeWidth: 1.6);
    // Gân lá giữa + gân phụ.
    line(canvas, const Offset(24, 11), const Offset(24, 36),
        IconPalette.wood.withValues(alpha: 0.55), width: 1.2);
    for (final dy in const [16.0, 22.0, 28.0]) {
      line(canvas, Offset(24, dy + 4), Offset(13, dy + 8),
          IconPalette.wood.withValues(alpha: 0.35), width: 0.8);
      line(canvas, Offset(24, dy + 4), Offset(35, dy + 8),
          IconPalette.wood.withValues(alpha: 0.35), width: 0.8);
    }
  }
}
