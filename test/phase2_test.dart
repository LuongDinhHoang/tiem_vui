import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vui/models/puzzle.dart';
import 'package:vui/models/shop_cosmetic.dart';
import 'package:vui/services/progress_store.dart';
import 'package:vui/services/puzzle_selector.dart';
import 'package:vui/services/share_service.dart';

List<Puzzle> _samplePuzzles() {
  final list = <Puzzle>[];
  for (var i = 0; i < 12; i++) {
    final diff = i < 4
        ? 'easy'
        : i < 8
            ? 'medium'
            : 'hard';
    list.add(Puzzle(
      id: 'p$i',
      tier: 0,
      difficulty: diff,
      scenarioTag: 'tag_$i',
      intentKey: 'intent_$i',
      customerName: 'Khách $i',
      customerEmoji: '🙂',
      dialogue: 'Câu hỏi $i',
      choices: const ['a0', 'a1', 'a2', 'a3', 'a4', 'a5'],
      correctItemId: 'a${i % 6}',
      explanation: 'Giải thích $i',
      wrongExplanations: const {},
    ));
  }
  return list;
}

void main() {
  setUp(() {
    ProgressStore.unlockOverride = false;
    activeTileTheme.value = 'default';
  });

  tearDown(() {
    ProgressStore.unlockOverride = null;
    activeTileTheme.value = 'default';
  });

  test('PuzzleSelector.selectDaily cố định theo ngày', () {
    final puzzles = _samplePuzzles();
    final day1a = PuzzleSelector.selectDaily(
      allPuzzles: puzzles,
      date: DateTime(2026, 12, 28),
    );
    final day1b = PuzzleSelector.selectDaily(
      allPuzzles: puzzles,
      date: DateTime(2026, 12, 28),
    );
    expect(day1a.length, 5);
    expect(day1a.map((p) => p.id).toList(), day1b.map((p) => p.id).toList());
  });

  test('ShareService.patternToEmoji chuyển đúng lưới Wordle', () {
    expect(
      ShareService.patternToEmoji(['g', 'y', 'r', 'g', 'g']),
      '🟩🟨🟥🟩🟩',
    );
  });

  test('ProgressStore lưu thử thách ngày và thưởng 30 xu lần đầu', () async {
    SharedPreferences.setMockInitialValues({});
    final store = ProgressStore(await SharedPreferences.getInstance());

    final bonus1 = await store.saveDailyChallengeResult(
      score: 480,
      pattern: const ['g', 'g', 'y', 'r', 'g'],
    );
    expect(bonus1, 30);
    expect(store.dailyChallengeCompletedToday, isTrue);
    expect(store.dailyChallengeScore, 480);
    expect(store.dailyChallengeStreak, 1);
    expect(store.coins, 30);

    final bonus2 = await store.saveDailyChallengeResult(
      score: 520,
      pattern: const ['g', 'g', 'g', 'g', 'g'],
    );
    expect(bonus2, 0);
    expect(store.dailyChallengeScore, 520);
    expect(store.coins, 30);
  });

  test('ProgressStore mua gạch bông và bật/tắt decor tiệm', () async {
    SharedPreferences.setMockInitialValues({'coins': 300});
    final store = ProgressStore(await SharedPreferences.getInstance());

    final tileOk = await store.buyTileTheme('teal');
    expect(tileOk, isTrue);
    expect(store.activeTileColor, 'teal');
    expect(activeTileTheme.value, 'teal');
    expect(store.coins, 240);

    final decorOk = await store.buyOrToggleDecor('lucky_cat');
    expect(decorOk, isTrue);
    expect(store.activeDecor, contains('lucky_cat'));
    expect(store.coins, 120);

    // Bật/tắt không trừ thêm xu
    final toggleOff = await store.buyOrToggleDecor('lucky_cat');
    expect(toggleOff, isTrue);
    expect(store.activeDecor, isNot(contains('lucky_cat')));
    expect(store.coins, 120);
  });

  test('activeDecor hoạt động đúng khi unlockOverride = true', () async {
    ProgressStore.unlockOverride = true;
    SharedPreferences.setMockInitialValues({});
    final store = ProgressStore(await SharedPreferences.getInstance());

    await store.buyOrToggleDecor('radio');
    expect(store.activeDecor, contains('radio'));

    await store.buyOrToggleDecor('radio');
    expect(store.activeDecor, isNot(contains('radio')));
  });
}
