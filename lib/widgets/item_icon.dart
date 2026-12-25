import 'package:flutter/material.dart';

import '../models/item.dart';
import 'item_icons/icon_painter_factory.dart';

class ItemIcon extends StatelessWidget {
  final Item item;
  final double size;

  const ItemIcon({super.key, required this.item, this.size = 34});

  @override
  Widget build(BuildContext context) {
    if (item.iconKind == 'custom') {
      return CustomPaint(
        painter: painterFor(item.iconValue),
        size: Size.square(size),
      );
    }
    if (item.iconKind == 'emoji') {
      // height: 1 ép khối chữ cao đúng fontSize; noScaling vì icon đã được
      // set size theo container, không theo cỡ chữ hệ thống.
      return Text(item.iconValue,
          style: TextStyle(fontSize: size, height: 1),
          textScaler: TextScaler.noScaling);
    }
    return Icon(_materialIcon(item.iconValue), size: size);
  }

  static IconData _materialIcon(String value) => switch (value) {
        'umbrella' => Icons.umbrella,
        'folder_zip' => Icons.folder_zip,
        'waves' => Icons.waves,
        'inventory_2' => Icons.inventory_2,
        'shopping_bag' => Icons.shopping_bag,
        'hearing' => Icons.hearing,
        'flip' => Icons.flip,
        'pan_tool' => Icons.pan_tool,
        'all_inclusive' => Icons.all_inclusive,
        'colorize' => Icons.colorize,
        'content_cut' => Icons.content_cut,
        'local_drink' => Icons.local_drink,
        'soap' => Icons.soap,
        'hardware' => Icons.hardware,
        'build' => Icons.build,
        'straighten' => Icons.straighten,
        'sanitizer' => Icons.sanitizer,
        _ => Icons.help_outline,
      };
}
