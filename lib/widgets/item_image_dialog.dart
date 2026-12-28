import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/item.dart';
import 'item_icon.dart';
import '../l10n/strings.dart';

class ItemImageDialog extends StatelessWidget {
  final Item item;
  final bool showTraits;

  const ItemImageDialog({
    super.key,
    required this.item,
    this.showTraits = false,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = item.image != null && item.image!.isNotEmpty;
    return Dialog(
      backgroundColor: GameColors.paper,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: GameColors.woodDark, width: 2.5),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: GameColors.primary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: s.close,
                      visualDensity: VisualDensity.compact,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, color: GameColors.woodDark),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                AspectRatio(
                  aspectRatio: showTraits ? 4 / 3 : 1,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: GameColors.pastelFor(item.id),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: GameColors.wood, width: 2),
                    ),
                    child: hasImage
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              item.image!,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => _fallbackPreview(),
                            ),
                          )
                        : _fallbackPreview(),
                  ),
                ),
                if (showTraits) ...[
                  const SizedBox(height: 12),
                  Text(
                    item.shortTrait,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: GameColors.primary,
                    ),
                  ),
                  if (item.traits.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    for (final t in item.traits)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '• ',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: GameColors.brick,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                t,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.35,
                                  color: GameColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: GameColors.brick,
                      foregroundColor: GameColors.paper,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Đóng',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fallbackPreview() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: ItemIcon(item: item, size: 120),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          s.noPhoto,
          style: TextStyle(
            fontSize: 13,
            fontStyle: FontStyle.italic,
            color: GameColors.dim,
          ),
        ),
      ],
    );
  }
}
