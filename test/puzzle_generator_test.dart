import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:vui/services/data_loader.dart';
import 'package:vui/services/item_capabilities.dart';
import 'package:vui/services/puzzle_generator.dart';

int _sharedWithSpec(String itemId, Set<String> required) =>
    (itemCaps[itemId] ?? const <String>{}).where(required.contains).length;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('moi NeedSpec chi dung 1 mon thoa man (dap an duy nhat)', () async {
    final data = await DataLoader.load(lang: 'vi');
    expect(itemCaps.length, data.items.length,
        reason: 'phai co caps cho du 40 mon');
    for (final sp in needSpecs) {
      final sat = PuzzleGenerator.satisfyingItems(data.items, sp.required);
      expect(sat.length, 1,
          reason: 'spec ${sp.id} phai co dung 1 dap an, dang co ${sat.length}');
    }
  });

  for (final lang in ['vi', 'en']) {
    test('generate ($lang) tao cau hop le, cau truc dung', () async {
      final data = await DataLoader.load(lang: lang);
      final ids = data.items.map((i) => i.id).toSet();
      for (final diff in ['easy', 'medium', 'hard']) {
        final puzzles = PuzzleGenerator.generate(
            items: data.items, lang: lang, difficulty: diff, count: 15);
        expect(puzzles.length, greaterThanOrEqualTo(10));
        for (final p in puzzles) {
          expect(p.choices.length, 6);
          expect(p.choices.toSet().length, 6);
          expect(p.choices.contains(p.correctItemId), true);
          expect(ids.contains(p.correctItemId), true);
          expect(p.dialogue.isNotEmpty, true);
          expect(p.explanation.isNotEmpty, true);
          expect(p.wrongExplanations.length, 5);
          final others =
              p.choices.where((c) => c != p.correctItemId).toSet();
          expect(p.wrongExplanations.keys.toSet(), others);
        }
      }
    });
  }

  test('do kho: hard uu tien distractor gan giong (chia se nhieu cap hon easy)',
      () async {
    final data = await DataLoader.load(lang: 'vi');
    Set<String> requiredOf(String intentKey) =>
        needSpecs.firstWhere((s) => s.id == intentKey).required;

    double meanShared(List<dynamic> puzzles) {
      var total = 0;
      var n = 0;
      for (final p in puzzles) {
        final req = requiredOf(p.intentKey as String);
        for (final c in (p.choices as List).cast<String>()) {
          if (c == p.correctItemId) continue;
          total += _sharedWithSpec(c, req);
          n++;
        }
      }
      return n == 0 ? 0 : total / n;
    }

    final easy = PuzzleGenerator.generate(
        items: data.items, lang: 'vi', difficulty: 'easy', count: 15,
        random: Random(42));
    final hard = PuzzleGenerator.generate(
        items: data.items, lang: 'vi', difficulty: 'hard', count: 15,
        random: Random(42));
    expect(meanShared(hard), greaterThan(meanShared(easy)));
  });
}
