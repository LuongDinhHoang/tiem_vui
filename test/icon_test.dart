import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vui/widgets/item_icons/icon_painter_factory.dart';

void main() {
  test('moi mon custom deu co painter rieng, khong roi vao fallback', () {
    final items = (jsonDecode(
            File('assets/data/items.json').readAsStringSync())['items'] as List)
        .cast<Map<String, dynamic>>();
    var customCount = 0;
    for (final item in items) {
      final icon = item['icon'] as Map<String, dynamic>;
      if (icon['kind'] != 'custom') continue;
      customCount++;
      expect(tryPainter(icon['value'] as String), isNotNull,
          reason: 'Thieu painter cho ${item['id']}');
    }
    expect(customCount, 30);
  });
}
