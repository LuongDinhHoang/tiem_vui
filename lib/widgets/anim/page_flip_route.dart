import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Chuyển màn kiểu "lật trang sổ": trang mới xoay quanh mép trái 3D.
class PageFlipRoute<T> extends PageRouteBuilder<T> {
  PageFlipRoute({required WidgetBuilder builder})
      : super(
          transitionDuration: const Duration(milliseconds: 520),
          reverseTransitionDuration: const Duration(milliseconds: 420),
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final t = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            ).value;
            final angle = (1 - t) * (math.pi / 2);
            return Transform(
              alignment: Alignment.centerLeft,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateY(-angle),
              child: Opacity(
                opacity: t.clamp(0.0, 1.0),
                child: child,
              ),
            );
          },
        );
}
