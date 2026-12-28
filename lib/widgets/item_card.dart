import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/item.dart';
import 'item_icon.dart';
import '../l10n/strings.dart';

enum CardMark { none, correct, chosenWrong, dimmed }

class ItemCard extends StatefulWidget {
  final Item item;
  final CardMark mark;
  final VoidCallback? onTap;
  final VoidCallback? onInfo;
  final bool hinted;

  const ItemCard({
    super.key,
    required this.item,
    this.mark = CardMark.none,
    this.onTap,
    this.onInfo,
    this.hinted = false,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final tappable = widget.onTap != null;
    return LayoutBuilder(builder: (context, constraints) {
      // Kích thước theo bề rộng thẻ: thẻ to (tablet, 2 cột) thì icon/chữ to theo.
      final cardWidth = constraints.maxWidth;
      final iconSize = cardWidth * 0.31;
      final nameFont = (cardWidth * 0.115).clamp(12.0, 22.0);
      Widget card = Card(
        color: _background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: _borderColor, width: _borderWidth),
        ),
        elevation: widget.mark == CardMark.none ? 2 : 4,
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            InkWell(
              onTap: widget.onTap,
              onTapDown:
                  tappable ? (_) => setState(() => _pressed = true) : null,
              onTapUp:
                  tappable ? (_) => setState(() => _pressed = false) : null,
              onTapCancel:
                  tappable ? () => setState(() => _pressed = false) : null,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(6, 8, 6, 6),
                child: Column(
                  children: [
                    // Khối icon + tên co lại vừa thẻ khi tên dài, không tràn.
                    Flexible(
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: SizedBox(
                            width: cardWidth - 12,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ItemIcon(item: widget.item, size: iconSize),
                                const SizedBox(height: 4),
                                Text(
                                  widget.item.name,
                                  textAlign: TextAlign.center,
                                  maxLines: 3,
                                  softWrap: true,
                                  style: TextStyle(
                                      fontSize: nameFont,
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 18,
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: _badge(cardWidth * 0.093),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (widget.onInfo != null)
              Positioned(
                top: 4,
                right: 4,
                child: Semantics(
                  button: true,
                  label: s.viewPhoto(widget.item.name),
                  child: Material(
                    color: GameColors.paper.withValues(alpha: 0.88),
                    shape: const CircleBorder(
                      side: BorderSide(color: GameColors.wood, width: 1),
                    ),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: widget.onInfo,
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.info_outline,
                          size: 18,
                          color: GameColors.woodDark,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
      if (!reduceMotion) {
        card = AnimatedScale(
          scale: _pressed ? 0.95 : 1,
          duration: const Duration(milliseconds: 80),
          child: card,
        );
        if (widget.mark == CardMark.correct) {
          card = TweenAnimationBuilder<double>(
            tween: Tween(begin: 1, end: 1.07),
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutBack,
            builder: (context, scale, child) =>
                Transform.scale(scale: scale, child: child),
            child: card,
          );
        }
      }
      return Semantics(
        button: true,
        label: '${widget.item.name}${_markLabel()}',
        child: card,
      );
    });
  }

  Color get _background {
    switch (widget.mark) {
      case CardMark.correct:
        return GameColors.greenSoft;
      case CardMark.chosenWrong:
        return GameColors.redSoft;
      case CardMark.dimmed:
        return Colors.white;
      default:
        return GameColors.pastelFor(widget.item.id);
    }
  }

  Color get _borderColor {
    switch (widget.mark) {
      case CardMark.correct:
        return GameColors.green;
      case CardMark.chosenWrong:
        return GameColors.red;
      case CardMark.dimmed:
        return Colors.white;
      default:
        return widget.hinted ? GameColors.yellow : GameColors.wood;
    }
  }

  double get _borderWidth =>
      widget.mark == CardMark.correct ||
              widget.mark == CardMark.chosenWrong ||
              widget.hinted
          ? 3
          : 2;

  Widget? _badge(double badgeFont) {
    switch (widget.mark) {
      case CardMark.correct:
        return Text(
          s.bestMatch,
          style: TextStyle(
              fontSize: badgeFont.clamp(10.0, 15.0),
              fontWeight: FontWeight.w700,
              color: GameColors.green),
        );
      case CardMark.chosenWrong:
        return Text(
          s.yourPick,
          style: TextStyle(
              fontSize: badgeFont.clamp(10.0, 15.0),
              fontWeight: FontWeight.w700,
              color: GameColors.red),
        );
      default:
        if (widget.hinted) {
          return Text(s.hintLabel,
              style: TextStyle(
                  fontSize: badgeFont.clamp(10.0, 15.0),
                  fontWeight: FontWeight.w700,
                  color: GameColors.orange));
        }
        return null;
    }
  }

  String _markLabel() {
    switch (widget.mark) {
      case CardMark.correct:
        return ' — món phù hợp';
      case CardMark.chosenWrong:
        return ' — món bạn đã chọn, chưa đúng';
      case CardMark.dimmed:
        return '';
      default:
        return '';
    }
  }
}
