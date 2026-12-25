import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:vui/models/puzzle.dart';
import 'package:vui/services/puzzle_selector.dart';

Puzzle makePuzzle(
  String id, {
  String difficulty = 'easy',
  int tier = 0,
  String intentKey = '',
  String answer = 'a0',
  List<String>? choices,
}) {
  final ids = choices ?? ['a0', 'a1', 'a2', 'a3', 'a4', 'a5'];
  return Puzzle(
    id: id,
    tier: tier,
    difficulty: difficulty,
    scenarioTag: 'di_lam',
    intentKey: intentKey.isEmpty ? 'intent_$id' : intentKey,
    customerName: 'Cô Hoa',
    customerEmoji: '👩',
    dialogue: 'Lời khách $id',
    choices: ids,
    correctItemId: answer,
    explanation: 'Giải thích $id',
    wrongExplanations: {
      for (final c in ids.where((c) => c != answer)) c: 'Sai vì $c',
    },
  );
}

void main() {
  final allItems = {'a0', 'a1', 'a2', 'a3', 'a4', 'a5'};

  List<Puzzle> pool(int count,
          {String difficulty = 'easy', int start = 0}) => [
        for (var i = 0; i < count; i++)
          makePuzzle('p${start + i}',
              difficulty: difficulty, intentKey: 'ik${start + i}'),
      ];

  test('loc cau theo snapshot mon da mo', () {
    final puzzles = pool(10);
    final locked = [
      makePuzzle('locked', choices: ['a0', 'a1', 'a2', 'a3', 'a4', 'x9']),
    ];
    final picked = PuzzleSelector.selectShift(
      allPuzzles: [...puzzles, ...locked],
      unlockedItemIds: allItems,
      recentIds: const [],
      firstShiftEver: false,
      random: Random(42),
    );
    expect(picked.any((p) => p.id == 'locked'), false);
    expect(picked.length, 5);
  });

  test('ca dau: 3 easy + 2 medium', () {
    final puzzles = [
      ...pool(10, difficulty: 'easy', start: 0),
      ...pool(10, difficulty: 'medium', start: 100),
      ...pool(10, difficulty: 'hard', start: 200),
    ];
    final picked = PuzzleSelector.selectShift(
      allPuzzles: puzzles,
      unlockedItemIds: allItems,
      recentIds: const [],
      firstShiftEver: true,
    );
    expect(picked.where((p) => p.difficulty == 'easy').length, 3);
    expect(picked.where((p) => p.difficulty == 'medium').length, 2);
  });

  test('ca thuong: 2 easy + 2 medium + 1 hard', () {
    final puzzles = [
      ...pool(10, difficulty: 'easy', start: 0),
      ...pool(10, difficulty: 'medium', start: 100),
      ...pool(10, difficulty: 'hard', start: 200),
    ];
    final picked = PuzzleSelector.selectShift(
      allPuzzles: puzzles,
      unlockedItemIds: allItems,
      recentIds: const [],
      firstShiftEver: false,
    );
    expect(picked.where((p) => p.difficulty == 'easy').length, 2);
    expect(picked.where((p) => p.difficulty == 'medium').length, 2);
    expect(picked.where((p) => p.difficulty == 'hard').length, 1);
  });

  test('khong trung id va intentKey trong ca', () {
    final puzzles = [
      for (var i = 0; i < 10; i++)
        makePuzzle('p$i', intentKey: 'ik${i ~/ 2}'),
    ];
    final picked = PuzzleSelector.selectShift(
      allPuzzles: puzzles,
      unlockedItemIds: allItems,
      recentIds: const [],
      firstShiftEver: false,
    );
    expect(picked.map((p) => p.id).toSet().length, picked.length);
    expect(picked.map((p) => p.intentKey).toSet().length, picked.length);
    expect(picked.length, 5);
  });

  test('uu tien cau khong nam trong lich su gan day', () {
    final puzzles = pool(10);
    final picked = PuzzleSelector.selectShift(
      allPuzzles: puzzles,
      unlockedItemIds: allItems,
      recentIds: ['p0', 'p1', 'p2', 'p3', 'p4'],
      firstShiftEver: false,
    );
    expect(
        picked.any(
            (p) => const ['p0', 'p1', 'p2', 'p3', 'p4'].contains(p.id)),
        false);
  });

  test('ca sau mo khoa: uu tien dap an la mon moi', () {
    final puzzles = [
      ...pool(10),
      makePuzzle('new1', intentKey: 'ik_new1', answer: 'a1'),
      makePuzzle('new2', intentKey: 'ik_new2', answer: 'a1'),
    ];
    final picked = PuzzleSelector.selectShift(
      allPuzzles: puzzles,
      unlockedItemIds: allItems,
      recentIds: const [],
      firstShiftEver: false,
      unlockShift: true,
      newTierItemIds: {'a1'},
    );
    expect(picked.any((p) => p.correctItemId == 'a1'), true);
  });

  test('thieu nhom hard van khong chan ca', () {
    final puzzles = [
      ...pool(4, difficulty: 'easy', start: 0),
      ...pool(4, difficulty: 'medium', start: 100),
    ];
    final picked = PuzzleSelector.selectShift(
      allPuzzles: puzzles,
      unlockedItemIds: allItems,
      recentIds: const [],
      firstShiftEver: false,
    );
    expect(picked.length, 5);
  });
}
