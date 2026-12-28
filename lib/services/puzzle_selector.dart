import 'dart:math';

import '../models/puzzle.dart';

class PuzzleSelector {
  static const shiftSize = 5;

  static List<Puzzle> selectShift({
    required List<Puzzle> allPuzzles,
    required Set<String> unlockedItemIds,
    required List<String> recentIds,
    required bool firstShiftEver,
    bool unlockShift = false,
    Set<String>? newTierItemIds,
    Random? random,
  }) {
    final rnd = random ?? Random();
    final eligible = allPuzzles
        .where((p) => unlockedItemIds.containsAll(p.choices))
        .toList();
    final mix = firstShiftEver
        ? const ['easy', 'easy', 'easy', 'medium', 'medium']
        : const ['easy', 'easy', 'medium', 'medium', 'hard'];

    final picked = <Puzzle>[];
    final usedIds = <String>{};
    final usedIntentKeys = <String>{};
    final usedAnswers = <String>{};
    var needNewTierAnswer = unlockShift && newTierItemIds != null;

    for (final target in mix) {
      var pool = eligible.where((p) => p.difficulty == target).toList();
      if (needNewTierAnswer) {
        final withNew =
            pool.where((p) => newTierItemIds!.contains(p.correctItemId)).toList();
        if (withNew.isNotEmpty) pool = withNew;
      }
      final chosen =
          _pick(pool, usedIds, usedIntentKeys, usedAnswers, recentIds, rnd);
      if (chosen == null) continue;
      _register(chosen, picked, usedIds, usedIntentKeys, usedAnswers);
      if (needNewTierAnswer && newTierItemIds!.contains(chosen.correctItemId)) {
        needNewTierAnswer = false;
      }
    }

    while (picked.length < shiftSize) {
      final chosen =
          _pick(eligible, usedIds, usedIntentKeys, usedAnswers, recentIds, rnd);
      if (chosen == null) break;
      _register(chosen, picked, usedIds, usedIntentKeys, usedAnswers);
    }
    return picked;
  }

  static Puzzle selectTutorial(
      List<Puzzle> allPuzzles, List<String> recentIds,
      {Random? random}) {
    final rnd = random ?? Random();
    final base =
        allPuzzles.where((p) => p.tier == 0 && p.difficulty == 'easy').toList();
    final fresh = base.where((p) => !recentIds.contains(p.id)).toList();
    final pool = fresh.isNotEmpty ? fresh : base;
    return pool[rnd.nextInt(pool.length)];
  }

  /// Sinh bộ 5 câu cố định theo ngày (tất cả người chơi giống nhau trong ngày).
  /// Seed cố định từ YYYYMMDD, cân bằng độ khó dễ → vừa → khó.
  static List<Puzzle> selectDaily({
    required List<Puzzle> allPuzzles,
    DateTime? date,
  }) {
    final d = date ?? DateTime.now();
    final seed = d.year * 10000 + d.month * 100 + d.day;
    final rnd = Random(seed);
    final sorted = List<Puzzle>.of(allPuzzles)
      ..sort((a, b) => a.id.compareTo(b.id));
    const mix = ['easy', 'easy', 'medium', 'medium', 'hard'];
    final picked = <Puzzle>[];
    final usedIds = <String>{};
    final usedIntentKeys = <String>{};
    final usedAnswers = <String>{};

    for (final target in mix) {
      final pool = sorted.where((p) => p.difficulty == target).toList();
      final chosen =
          _pick(pool, usedIds, usedIntentKeys, usedAnswers, const [], rnd);
      if (chosen == null) continue;
      _register(chosen, picked, usedIds, usedIntentKeys, usedAnswers);
    }

    while (picked.length < shiftSize) {
      final chosen =
          _pick(sorted, usedIds, usedIntentKeys, usedAnswers, const [], rnd);
      if (chosen == null) break;
      _register(chosen, picked, usedIds, usedIntentKeys, usedAnswers);
    }
    return picked;
  }

  static Puzzle? _pick(
    List<Puzzle> pool,
    Set<String> usedIds,
    Set<String> usedIntentKeys,
    Set<String> usedAnswers,
    List<String> recentIds,
    Random rnd,
  ) {
    for (final level in _relaxationLevels(
        pool, usedIds, usedIntentKeys, usedAnswers, recentIds)) {
      if (level.isNotEmpty) return level[rnd.nextInt(level.length)];
    }
    return null;
  }

  static List<List<Puzzle>> _relaxationLevels(
    List<Puzzle> pool,
    Set<String> usedIds,
    Set<String> usedIntentKeys,
    Set<String> usedAnswers,
    List<String> recentIds,
  ) {
    final fresh = pool
        .where((p) =>
            !usedIds.contains(p.id) && !usedIntentKeys.contains(p.intentKey))
        .toList();
    final notRecent =
        fresh.where((p) => !recentIds.contains(p.id)).toList();
    final notRecentNewAnswer = notRecent
        .where((p) => !usedAnswers.contains(p.correctItemId))
        .toList();
    final recentSorted = fresh
        .where((p) => recentIds.contains(p.id))
        .toList()
      ..sort((a, b) =>
          recentIds.indexOf(b.id).compareTo(recentIds.indexOf(a.id)));
    return [
      notRecentNewAnswer,
      notRecent,
      recentSorted,
      fresh,
    ];
  }

  static void _register(
    Puzzle puzzle,
    List<Puzzle> picked,
    Set<String> usedIds,
    Set<String> usedIntentKeys,
    Set<String> usedAnswers,
  ) {
    picked.add(puzzle);
    usedIds.add(puzzle.id);
    usedIntentKeys.add(puzzle.intentKey);
    usedAnswers.add(puzzle.correctItemId);
  }
}
