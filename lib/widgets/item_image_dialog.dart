import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../models/item.dart';
import 'item_icon.dart';

class ItemImageDialog extends StatelessWidget {
  final Item item;

  const ItemImageDialog({super.key, required this.item});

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
        constraints: const BoxConstraints(maxWidth: 340),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
                    tooltip: 'Đóng',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: GameColors.woodDark),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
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
        const Text(
          'Chưa có ảnh thực tế',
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
