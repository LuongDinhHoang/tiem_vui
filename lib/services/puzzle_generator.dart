import 'dart:math';

import '../models/item.dart';
import '../models/puzzle.dart';
import 'item_capabilities.dart';

/// Sinh câu đố động từ schema thuộc tính ([itemCaps]) + danh sách [needSpecs].
/// Mỗi câu chỉ có ĐÚNG 1 đáp án đúng (bộ thuộc tính [NeedSpec.required] khớp duy
/// nhất 1 món trong kho). Dùng cho Endless / Daily / endgame để nội dung
/// không bao giờ cạn và độ khó leo thang.
class PuzzleGenerator {
  /// Các món thỏa mãn toàn bộ [required] (theo [itemCaps]).
  static List<Item> satisfyingItems(List<Item> items, Set<String> required) =>
      items
          .where((it) => (itemCaps[it.id] ?? const <String>{}).containsAll(required))
          .toList();

  static Set<String> _capsOf(Item it) => itemCaps[it.id] ?? const <String>{};

  static const _namesVi = [
    ('Cô Hoa', '👩'), ('Chú Ba', '👨'), ('Bà Sáu', '👵'),
    ('Ông Chín', '👴'), ('Anh Hai', '🧑'), ('Chị Lan', '👩'),
  ];
  static const _namesEn = [
    ('Ms. Hoa', '👩'), ('Mr. Ba', '👨'), ('Mrs. Sau', '👵'),
    ('Mr. Chin', '👴'), ('Mr. Hai', '🧑'), ('Ms. Lan', '👩'),
  ];

  /// Sinh tối đa [count] câu. [difficulty] ∈ {easy, medium, hard}.
  static List<Puzzle> generate({
    required List<Item> items,
    required String lang,
    String difficulty = 'medium',
    int count = 10,
    Random? random,
  }) {
    final rnd = random ?? Random();
    final out = <Puzzle>[];
    final specs = List<NeedSpec>.of(needSpecs)..shuffle(rnd);
    final names = lang == 'en' ? _namesEn : _namesVi;
    var gi = 0;

    for (final sp in specs) {
      if (out.length >= count) break;
      final candidates = satisfyingItems(items, sp.required);
      if (candidates.length != 1) continue; // bỏ spec mập mờ (không nên xảy ra)
      final correct = candidates.first;

      final pool = items
          .where((it) =>
              it.id != correct.id && !_capsOf(it).containsAll(sp.required))
          .toList();
      if (pool.length < 5) continue;

      int shared(Item it) => _capsOf(it).where(sp.required.contains).length;
      if (difficulty == 'hard') {
        pool.sort((a, b) => shared(b).compareTo(shared(a)));
      } else if (difficulty == 'medium') {
        pool.shuffle(rnd);
        pool.sort((a, b) => (shared(b) ~/ 2).compareTo(shared(a) ~/ 2));
      } else {
        pool.shuffle(rnd);
      }
      final distractors = pool.take(5).toList();

      final (cname, cemoji) = names[rnd.nextInt(names.length)];
      final reasonNotFit =
          lang == 'en' ? "doesn't meet this need." : 'không đáp ứng nhu cầu này.';

      out.add(Puzzle(
        id: 'gen_${sp.id}_$gi',
        tier: 0,
        difficulty: difficulty,
        scenarioTag: sp.scenario,
        intentKey: sp.id,
        customerName: cname,
        customerEmoji: cemoji,
        dialogue: lang == 'en' ? sp.dialogueEn : sp.dialogueVi,
        choices: [correct.id, ...distractors.map((d) => d.id)]..shuffle(rnd),
        correctItemId: correct.id,
        explanation: lang == 'en' ? sp.explEn : sp.explVi,
        wrongExplanations: {
          for (final d in distractors) d.id: '${d.name} $reasonNotFit',
        },
      ));
      gi++;
    }
    return out;
  }
}
