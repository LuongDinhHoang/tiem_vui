import 'package:flutter/material.dart';

import '../../game_theme.dart';
import '../coin_icon.dart';

/// Chip thưởng xu: số xu chạy đếm lên + đồng xu nảy nhẹ khi bắt đầu.
class CoinRewardChip extends StatelessWidget {
  final int amount;
  final double scale;
  final Color background;

  const CoinRewardChip({
    super.key,
    required this.amount,
    this.scale = 1,
    this.background = GameColors.yellow,
  });

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 14 * scale, vertical: 8 * scale),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: GameColors.woodDark, width: 2),
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: amount.toDouble()),
        duration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          final pulse = reduceMotion
              ? 1.0
              : 1 + 0.18 * (1 - (value / (amount == 0 ? 1 : amount)));
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.scale(
                scale: pulse,
                child: CoinIcon(size: 19 * scale),
              ),
              SizedBox(width: 6 * scale),
              Text(
                '+${value.round()} xu',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 17 * scale,
                  fontWeight: FontWeight.w800,
                  color: GameColors.ink,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
