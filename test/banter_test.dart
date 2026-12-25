import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('banter.json du 5 nhom, moi nhom >= 5 cau khac rong', () {
    final data = jsonDecode(File('assets/data/banter.json').readAsStringSync())
        as Map<String, dynamic>;
    expect(
      data.keys.toSet(),
      {'intro', 'hurry', 'correct', 'wrong', 'timeout'},
    );
    for (final entry in data.entries) {
      final lines = (entry.value as List).cast<String>();
      expect(lines.length, greaterThanOrEqualTo(5), reason: entry.key);
      for (final line in lines) {
        expect(line.trim().isNotEmpty, true,
            reason: '${entry.key} co cau rong');
      }
    }
  });
}
