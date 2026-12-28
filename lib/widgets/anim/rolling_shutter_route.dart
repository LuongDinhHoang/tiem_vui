import 'package:flutter/material.dart';

/// Chuyển màn kiểu "cửa cuốn": trang mới trượt xuống từ trên như tấm cuốn.
class RollingShutterRoute<T> extends PageRouteBuilder<T> {
  RollingShutterRoute({required WidgetBuilder builder})
      : super(
          transitionDuration: const Duration(milliseconds: 430),
          reverseTransitionDuration: const Duration(milliseconds: 340),
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            );
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, -1),
                end: Offset.zero,
              ).animate(curved),
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x66000000),
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: child,
              ),
            );
          },
        );
}
