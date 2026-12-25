import 'package:flutter/material.dart';

import '../../game_theme.dart';

/// Nút kiểu biển hiệu sơn tay: khung kép, bóng đổ lệch dưới-phải.
class RetroButton extends StatelessWidget {
  final String label;
  final double scale;
  final Color fill;
  final Color textColor;
  final VoidCallback onTap;

  /// Rộng cố định (nhân scale). Null = giãn theo parent (dùng trong Row/Expanded).
  final double? width;
  final double fontSize;

  const RetroButton({
    super.key,
    required this.label,
    required this.scale,
    required this.fill,
    required this.onTap,
    this.textColor = GameColors.paper,
    this.width,
    this.fontSize = 22,
  });

  @override
  Widget build(BuildContext context) {
    final isFill = fill != GameColors.paper;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width == null ? double.infinity : width! * scale,
        padding: EdgeInsets.symmetric(vertical: 9 * scale),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isFill ? GameColors.woodDark : GameColors.wood,
            width: 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: GameColors.ink.withValues(alpha: 0.35),
              offset: const Offset(3, 4),
            ),
          ],
        ),
        child: Container(
          margin: const EdgeInsets.all(3),
          padding: EdgeInsets.symmetric(vertical: 2 * scale),
          decoration: BoxDecoration(
            border: Border.all(
              color: isFill
                  ? GameColors.paper.withValues(alpha: 0.7)
                  : GameColors.wood.withValues(alpha: 0.7),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: fontSize * scale,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
