import 'package:flutter/material.dart';

import '../../game_theme.dart';

/// Nút kiểu biển hiệu sơn tay: viền gỗ gọn gàng, bóng ấm nhẹ.
/// Nút nền màu (primary) có thêm đường chỉ kem mảnh bên trong như biển sơn.
class RetroButton extends StatefulWidget {
  final String label;
  final double scale;
  final Color fill;
  final Color textColor;
  final Color? borderColor;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback onTap;

  /// Rộng cố định (nhân scale). Null = giãn theo parent (dùng trong Row/Expanded).
  final double? width;
  final double fontSize;
  final double? letterSpacing;

  const RetroButton({
    super.key,
    required this.label,
    required this.scale,
    required this.fill,
    required this.onTap,
    this.textColor = GameColors.paper,
    this.borderColor,
    this.leading,
    this.trailing,
    this.width,
    this.fontSize = 22,
    this.letterSpacing,
  });

  @override
  State<RetroButton> createState() => _RetroButtonState();
}

class _RetroButtonState extends State<RetroButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scale = widget.scale;
    final isFill = widget.fill != GameColors.paper;
    final border = widget.borderColor ??
        (isFill ? GameColors.woodDark : GameColors.wood);

    final labelWidget = Flexible(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          widget.label,
          maxLines: 1,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: widget.fontSize * scale,
            fontWeight: FontWeight.w800,
            letterSpacing: widget.letterSpacing ?? (isFill ? 1.0 : 0.3),
            color: widget.textColor,
          ),
        ),
      ),
    );

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.leading != null) ...[
          widget.leading!,
          SizedBox(width: 6 * scale),
        ],
        labelWidget,
        if (widget.trailing != null) ...[
          SizedBox(width: 8 * scale),
          widget.trailing!,
        ],
      ],
    );

    Widget inner = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 12 * scale,
        vertical: (isFill ? 11 : 10) * scale,
      ),
      child: Center(child: content),
    );

    if (isFill) {
      inner = Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          border: Border.all(
            color: GameColors.paper.withValues(alpha: 0.45),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 10 * scale,
            vertical: 7 * scale,
          ),
          child: Center(child: content),
        ),
      );
    }

    Widget button = Container(
      width: widget.width == null ? double.infinity : widget.width! * scale,
      decoration: BoxDecoration(
        color: widget.fill,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: border,
          width: isFill ? 2.0 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: GameColors.ink.withValues(alpha: isFill ? 0.22 : 0.08),
            offset: Offset(0, isFill ? 3 : 2),
            blurRadius: isFill ? 0 : 0,
          ),
        ],
      ),
      child: inner,
    );
    if (!MediaQuery.of(context).disableAnimations) {
      button = AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 90),
        curve: Curves.easeOut,
        child: button,
      );
    }
    return Semantics(
      button: true,
      label: widget.label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: button,
      ),
    );
  }
}
