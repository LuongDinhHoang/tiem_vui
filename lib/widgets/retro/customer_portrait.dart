import 'package:flutter/material.dart';

import '../item_icons/icon_base.dart';
import 'customer_looks.dart';

export 'customer_looks.dart' show CustomerLook, CustomerKind, kindFor;

class CustomerPortrait extends StatelessWidget {
  final String emoji;
  final String name;
  final double size;

  const CustomerPortrait({
    super.key,
    required this.emoji,
    required this.name,
    this.size = 42,
  });

  @override
  Widget build(BuildContext context) {
    final look = lookFor(name, emoji);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _bg(look.kind),
        shape: BoxShape.circle,
        border: Border.all(color: IconPalette.outline, width: 2),
      ),
      child: ClipOval(
        child: CustomPaint(painter: _PortraitPainter(look)),
      ),
    );
  }

  static Color _bg(CustomerKind k) => switch (k) {
        CustomerKind.grandma => const Color(0xFFF0E2C2),
        CustomerKind.grandpa => const Color(0xFFDCE4EE),
        CustomerKind.woman => const Color(0xFFEFD6D8),
        CustomerKind.man => const Color(0xFFCFE3D6),
        CustomerKind.girl => const Color(0xFFF6E1E6),
        CustomerKind.boy => const Color(0xFFE8E3C4),
      };
}

/// Chân dung vẽ tay trong hệ 100x100, cùng nét với bà cụ bán tạp hóa.
class _PortraitPainter extends CustomPainter {
  final CustomerLook look;

  const _PortraitPainter(this.look);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100, size.width / 100);
    const o = IconPalette.outline;
    const blush = Color(0xFFE7A9A0);
    final skin = look.skin;
    final skinShade = _darken(skin, 0.12);

    _drawTorso(canvas, o, skinShade);
    _drawHairBack(canvas, o);
    _drawHead(canvas, o, skin, skinShade, blush);
    _drawHairFront(canvas, o);
    _drawFace(canvas, o, blush);
    _drawHeadwear(canvas, o);
    if (look.earrings) {
      circle(canvas, const Offset(22, 52), 2.6,
          fill: const Color(0xFFD9A62B), stroke: o, strokeWidth: 1);
      circle(canvas, const Offset(78, 52), 2.6,
          fill: const Color(0xFFD9A62B), stroke: o, strokeWidth: 1);
    }
  }

  void _drawTorso(Canvas canvas, Color o, Color skinShade) {
    shape(
        canvas,
        Path()
          ..moveTo(16, 100)
          ..lineTo(24, 78)
          ..quadraticBezierTo(50, 66, 76, 78)
          ..lineTo(84, 100)
          ..close(),
        fill: look.shirt,
        stroke: o);
    rr(canvas, const Rect.fromLTWH(44, 62, 12, 12), 4,
        fill: skinShade, stroke: o);
  }

  void _drawHead(Canvas canvas, Color o, Color skin, Color skinShade,
      Color blush) {
    circle(canvas, const Offset(50, 42), 27, fill: skin, stroke: o);
  }

  /// Tóc phía sau đầu (vẽ trước mặt để lộ viền).
  void _drawHairBack(Canvas canvas, Color o) {
    final hc = look.hair;
    switch (look.hairStyle) {
      case HairStyle.long:
        shape(
            canvas,
            Path()
              ..moveTo(19, 66)
              ..lineTo(22, 34)
              ..quadraticBezierTo(24, 12, 50, 12)
              ..quadraticBezierTo(76, 12, 78, 34)
              ..lineTo(81, 66)
              ..close(),
            fill: hc,
            stroke: o);
        break;
      case HairStyle.pigtails:
        circle(canvas, const Offset(22, 48), 10, fill: hc, stroke: o);
        circle(canvas, const Offset(78, 48), 10, fill: hc, stroke: o);
        break;
      default:
        break;
    }
  }

  /// Tóc phía trên trán (vẽ đè lên đỉnh đầu).
  void _drawHairFront(Canvas canvas, Color o) {
    final hc = look.hair;
    final cap = Path()
      ..moveTo(23, 42)
      ..quadraticBezierTo(24, 13, 50, 13)
      ..quadraticBezierTo(76, 13, 77, 42)
      ..quadraticBezierTo(64, 27, 50, 27)
      ..quadraticBezierTo(36, 27, 23, 42)
      ..close();
    switch (look.hairStyle) {
      case HairStyle.baldSide:
        shape(
            canvas,
            Path()
              ..moveTo(23, 44)
              ..quadraticBezierTo(23, 30, 33, 25)
              ..quadraticBezierTo(30, 40, 32, 47)
              ..close(),
            fill: hc,
            stroke: o);
        shape(
            canvas,
            Path()
              ..moveTo(77, 44)
              ..quadraticBezierTo(77, 30, 67, 25)
              ..quadraticBezierTo(70, 40, 68, 47)
              ..close(),
            fill: hc,
            stroke: o);
        break;
      case HairStyle.bun:
        shape(canvas, cap, fill: hc, stroke: o);
        circle(canvas, const Offset(50, 12), 10, fill: hc, stroke: o);
        break;
      case HairStyle.curly:
        shape(canvas, cap, fill: hc, stroke: o);
        circle(canvas, const Offset(34, 24), 8, fill: hc, stroke: o);
        circle(canvas, const Offset(50, 18), 9, fill: hc, stroke: o);
        circle(canvas, const Offset(66, 24), 8, fill: hc, stroke: o);
        break;
      case HairStyle.long:
      case HairStyle.pigtails:
      case HairStyle.short:
        shape(canvas, cap, fill: hc, stroke: o);
        break;
    }
  }

  void _drawFace(Canvas canvas, Color o, Color blush) {
    final elderly = look.kind == CustomerKind.grandma ||
        look.kind == CustomerKind.grandpa;
    if (elderly) {
      shape(canvas,
          Path()..moveTo(38, 44)..quadraticBezierTo(42, 39, 46, 44),
          stroke: o, strokeWidth: 1.8);
      shape(canvas,
          Path()..moveTo(54, 44)..quadraticBezierTo(58, 39, 62, 44),
          stroke: o, strokeWidth: 1.8);
    } else {
      circle(canvas, const Offset(42, 44), 2.3, fill: o);
      circle(canvas, const Offset(58, 44), 2.3, fill: o);
    }
    if (look.glasses) {
      circle(canvas, const Offset(42, 44), 8, stroke: o, strokeWidth: 1.6);
      circle(canvas, const Offset(58, 44), 8, stroke: o, strokeWidth: 1.6);
      line(canvas, const Offset(50, 44), const Offset(50, 44), o, width: 1.6);
    }
    circle(canvas, const Offset(33, 51), 4, fill: blush.withValues(alpha: 0.7));
    circle(canvas, const Offset(67, 51), 4, fill: blush.withValues(alpha: 0.7));
    shape(canvas,
        Path()..moveTo(43, 53)..quadraticBezierTo(50, 60, 57, 53),
        stroke: o, strokeWidth: 2);
    if (look.mustache) {
      shape(
          canvas,
          Path()
            ..moveTo(50, 50)
            ..quadraticBezierTo(44, 54, 40, 51)
            ..quadraticBezierTo(46, 48, 50, 50)
            ..quadraticBezierTo(54, 48, 60, 51)
            ..quadraticBezierTo(56, 54, 50, 50)
            ..close(),
        fill: look.hair,
        stroke: o,
        strokeWidth: 1);
    }
    if (look.beard) {
      shape(
          canvas,
          Path()
            ..moveTo(28, 54)
            ..quadraticBezierTo(30, 78, 50, 78)
            ..quadraticBezierTo(70, 78, 72, 54)
            ..quadraticBezierTo(62, 66, 50, 66)
            ..quadraticBezierTo(38, 66, 28, 54)
            ..close(),
        fill: look.hair,
        stroke: o,
        strokeWidth: 1.2);
    }
  }

  void _drawHeadwear(Canvas canvas, Color o) {
    switch (look.headwear) {
      case Headwear.none:
        break;
      case Headwear.conical:
        // Nón lá
        shape(
            canvas,
            Path()
              ..moveTo(50, 0)
              ..lineTo(16, 40)
              ..quadraticBezierTo(50, 52, 84, 40)
              ..close(),
            fill: const Color(0xFFE3D3A2),
            stroke: o);
        line(canvas, const Offset(50, 2), const Offset(50, 46),
            const Color(0xFFC9B778), width: 1);
        line(canvas, const Offset(50, 2), const Offset(34, 45),
            const Color(0xFFC9B778), width: 1);
        line(canvas, const Offset(50, 2), const Offset(66, 45),
            const Color(0xFFC9B778), width: 1);
        break;
      case Headwear.cap:
        shape(
            canvas,
            Path()
              ..moveTo(24, 30)
              ..quadraticBezierTo(26, 8, 50, 8)
              ..quadraticBezierTo(74, 8, 76, 30)
              ..close(),
            fill: look.shirt,
            stroke: o);
        rr(canvas, const Rect.fromLTWH(22, 27, 52, 6), 3,
            fill: _darken(look.shirt, 0.15), stroke: o, strokeWidth: 1.2);
        break;
    }
  }

  static Color _darken(Color c, double amount) {
    final hsl = HSLColor.fromColor(c);
    return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
  }

  @override
  bool shouldRepaint(covariant _PortraitPainter oldDelegate) =>
      oldDelegate.look != look;
}
