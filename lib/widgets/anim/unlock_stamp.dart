import 'package:flutter/material.dart';

import '../../game_theme.dart';

/// Con dấu "đóng" nện xuống 1 lần rồi đứng yên — dùng báo mở khoá / nâng cấp.
class UnlockStamp extends StatefulWidget {
  final String label;
  final Duration duration;

  const UnlockStamp({
    super.key,
    required this.label,
    this.duration = const Duration(milliseconds: 620),
  });

  @override
  State<UnlockStamp> createState() => _UnlockStampState();
}

class _UnlockStampState extends State<UnlockStamp>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: widget.duration)..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final text = Text(
      widget.label.toUpperCase(),
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontFamily: 'serif',
        fontSize: 22,
        fontWeight: FontWeight.w900,
        letterSpacing: 2,
        color: GameColors.brick,
      ),
    );
    final body = Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: GameColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: GameColors.brick, width: 3),
      ),
      child: text,
    );
    if (reduceMotion) {
      return Transform.rotate(angle: -0.08, child: body);
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        final scale = 1.6 - 0.6 * Curves.easeOutBack.transform(t);
        final opacity = (t / 0.25).clamp(0.0, 1.0);
        return Opacity(
          opacity: opacity,
          child: Transform.rotate(
            angle: -0.08 + 0.16 * (1 - t),
            child: Transform.scale(scale: scale, child: body),
          ),
        );
      },
    );
  }
}
