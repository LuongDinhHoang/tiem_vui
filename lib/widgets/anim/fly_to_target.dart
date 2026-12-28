import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Bay món đồ từ [start] tới [end] theo cung parabol rồi gọi [onDone].
/// Dùng trong Overlay của game để "món bay vào giỏ khách".
class FlyToTarget extends StatefulWidget {
  final Widget child;
  final Offset start;
  final Offset end;
  final Duration duration;
  final VoidCallback onDone;

  const FlyToTarget({
    super.key,
    required this.child,
    required this.start,
    required this.end,
    required this.onDone,
    this.duration = const Duration(milliseconds: 460),
  });

  @override
  State<FlyToTarget> createState() => _FlyToTargetState();
}

class _FlyToTargetState extends State<FlyToTarget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) widget.onDone();
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final control = Offset(
      (widget.start.dx + widget.end.dx) / 2,
      math.min(widget.start.dy, widget.end.dy) - 130,
    );
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = Curves.easeInOut.transform(_controller.value);
        final p = _quad(widget.start, control, widget.end, t);
        return Positioned(
          left: p.dx - 21,
          top: p.dy - 21,
          child: Opacity(
            opacity: (1 - 0.15 * t).clamp(0.0, 1.0),
            child: Transform.scale(
              scale: 1 - 0.5 * t,
              child: widget.child,
            ),
          ),
        );
      },
    );
  }

  Offset _quad(Offset a, Offset b, Offset c, double t) {
    final u = 1 - t;
    return a * (u * u) + b * (2 * u * t) + c * (t * t);
  }
}
