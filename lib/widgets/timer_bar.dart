import 'package:flutter/material.dart';

import '../game_theme.dart';

class TimerBar extends StatelessWidget {
  final int secondsLeft;
  final int totalSeconds;

  const TimerBar({
    super.key,
    required this.secondsLeft,
    required this.totalSeconds,
  });

  @override
  Widget build(BuildContext context) {
    final urgent = secondsLeft <= 5;
    final color = urgent ? GameColors.orange : GameColors.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: (secondsLeft / totalSeconds).clamp(0.0, 1.0),
                minHeight: 12,
                backgroundColor: Colors.white,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 64,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '$secondsLeft giây',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: urgent ? 18 : 16,
                  fontWeight: FontWeight.w800,
                  color: urgent ? GameColors.orange : GameColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
