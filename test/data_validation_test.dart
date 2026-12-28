import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const dataDir = 'assets/data';
const validScenarios = {
  'di_mua',
  'di_lam',
  'da_ngoai',
  'dong_goi_do_an',
  'bao_quan_do',
  'sua_do_nhe',
  'mat_dien',
  'sinh_hoat_phong_chung',
};
const validDifficulties = {'easy', 'medium', 'hard'};

Map<String, dynamic> readJson(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

void main() {
  late List<Map<String, dynamic>> items;
  late Map<String, Map<String, dynamic>> itemById;
  late List<Map<String, dynamic>> puzzles;

  setUpAll(() {
    final itemsRaw = readJson('$dataDir/items.json')['items'] as List;
    items = itemsRaw.cast<Map<String, dynamic>>();
    itemById = {for (final i in items) i['id'] as String: i};

    final files = Directory(dataDir)
        .listSync()
        .whereType<File>()
        .where((f) => f.path.contains('puzzles_'))
        .toList();
    puzzles = [];
    for (final f in files) {
      final list = readJson(f.path)['puzzles'] as List;
      puzzles.addAll(list.cast<Map<String, dynamic>>());
    }
  });

  group('items.json', () {
    test('co dung 40 mon, id duy nhat, tier 12/6/6/6/10', () {
      expect(items.length, 40);
      expect(itemById.length, 40);
      final byTier = <int, int>{};
      for (final i in items) {
        byTier[i['tier'] as int] = (byTier[i['tier'] as int] ?? 0) + 1;
      }
      expect(byTier[0], 12);
      expect(byTier[1], 6);
      expect(byTier[2], 6);
      expect(byTier[3], 6);
      expect(byTier[4], 10);
    });

    test('du truong: name, shortTrait, traits, icon', () {
      for (final i in items) {
        expect((i['name'] as String).isNotEmpty, true, reason: '${i['id']}');
        expect((i['shortTrait'] as String).isNotEmpty, true);
        expect((i['traits'] as List).length, greaterThanOrEqualTo(3));
        final icon = i['icon'] as Map<String, dynamic>;
        expect(icon['kind'], anyOf('custom', 'emoji', 'material'));
        expect((icon['value'] as String).isNotEmpty, true);
      }
    });
  });

  group('puzzles', () {
    test('tong 315 cau', () {
      expect(puzzles.length, 315);
    });

    test('phan bo theo tier 90/62/70/78/12', () {
      final byTier = <int, int>{};
      for (final p in puzzles) {
        byTier[p['tier'] as int] = (byTier[p['tier'] as int] ?? 0) + 1;
      }
      expect(byTier[0], 90);
      expect(byTier[1], 62);
      expect(byTier[2], 70);
      expect(byTier[3], 78);
      expect(byTier[4], 15);
    });

    test('phan bo do kho 100 easy / 142 medium / 73 hard', () {
      final byDiff = <String, int>{};
      for (final p in puzzles) {
        byDiff[p['difficulty'] as String] =
            (byDiff[p['difficulty'] as String] ?? 0) + 1;
      }
      expect(byDiff['easy'], 100);
      expect(byDiff['medium'], 142);
      expect(byDiff['hard'], 73);
    });

    test('ma tran tier + difficulty', () {
      final matrix = <String, int>{};
      for (final p in puzzles) {
        final key = 't${p['tier']}_${p['difficulty']}';
        matrix[key] = (matrix[key] ?? 0) + 1;
      }
      expect(matrix, {
        't0_easy': 39,
        't0_medium': 40,
        't0_hard': 11,
        't1_easy': 30,
        't1_medium': 25,
        't1_hard': 7,
        't2_easy': 19,
        't2_medium': 29,
        't2_hard': 22,
        't3_easy': 7,
        't3_medium': 43,
        't3_hard': 28,
        't4_easy': 5,
        't4_medium': 5,
        't4_hard': 5,
      });
    });

    test('id duy nhat toan kho', () {
      final ids = puzzles.map((p) => p['id'] as String).toSet();
      expect(ids.length, 315);
    });

    test('cau truc: 6 lua chon khac nhau, dap an trong lua chon, 5 giai thich', () {
      for (final p in puzzles) {
        final id = p['id'] as String;
        final choices = (p['choices'] as List).cast<String>();
        expect(choices.length, 6, reason: id);
        expect(choices.toSet().length, 6, reason: id);
        expect(choices.contains(p['correctItemId']), true, reason: id);
        final wrong = p['wrongExplanations'] as Map<String, dynamic>;
        expect(wrong.length, 5, reason: id);
        final expectedKeys = choices.where((c) => c != p['correctItemId']).toSet();
        expect(wrong.keys.toSet(), expectedKeys, reason: id);
        for (final v in wrong.values) {
          expect((v as String).isNotEmpty, true, reason: id);
        }
        expect((p['explanation'] as String).isNotEmpty, true, reason: id);
        expect((p['dialogue'] as String).isNotEmpty, true, reason: id);
        expect((p['intentKey'] as String).isNotEmpty, true, reason: id);
        expect(validDifficulties.contains(p['difficulty']), true, reason: id);
        expect(validScenarios.contains(p['scenarioTag']), true, reason: id);
        final customer = p['customer'] as Map<String, dynamic>;
        expect((customer['name'] as String).isNotEmpty, true, reason: id);
        expect((customer['emoji'] as String).isNotEmpty, true, reason: id);
      }
    });

    test('moi lua chon ton tai trong items.json', () {
      for (final p in puzzles) {
        for (final c in (p['choices'] as List).cast<String>()) {
          expect(itemById.containsKey(c), true,
              reason: '${p['id']} tham chieu $c khong ton tai');
        }
      }
    });

    test('rang buoc tier: lua chon chi dung mon tier <= tier cau', () {
      for (final p in puzzles) {
        final tier = p['tier'] as int;
        for (final c in (p['choices'] as List).cast<String>()) {
          expect(itemById[c]!['tier'] as int, lessThanOrEqualTo(tier),
              reason: '${p['id']} dung mon tuong lai $c');
        }
      }
    });

    test('tier > 0: moi cau co it nhat 1 mon cung tier trong lua chon', () {
      for (final p in puzzles) {
        final tier = p['tier'] as int;
        if (tier == 0) continue;
        final has = (p['choices'] as List).cast<String>().any(
            (c) => itemById[c]!['tier'] as int == tier);
        expect(has, true, reason: '${p['id']} thieu mon tier $tier');
      }
    });

    test('it nhat mot nua cau moi dot co dap an la mon moi cua dot', () {
      for (final tier in [1, 2, 3, 4]) {
        final ofTier =
            puzzles.where((p) => p['tier'] as int == tier).toList();
        final newAnswers = ofTier.where((p) =>
            itemById[p['correctItemId']]!['tier'] as int == tier);
        expect(newAnswers.length, greaterThanOrEqualTo(ofTier.length / 2),
            reason: 'tier $tier');
      }
    });

    test('khong trung bo (intentKey + dap an + bối cảnh)', () {
      final seen = <String>[];
      for (final p in puzzles) {
        final key =
            '${p['intentKey']}_${p['correctItemId']}_${p['scenarioTag']}';
        expect(seen.contains(key), false,
            reason: '${p['id']} lap bo $key');
        seen.add(key);
      }
    });
  });
}
