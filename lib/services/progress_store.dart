import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_mode.dart';

class UpgradeKind {
  static const shelf = 'shelf';
  static const sign = 'sign';
  static const counter = 'counter';
}

const upgradeMaxLevel = 3;

class SessionReward {
  final int coinsEarned;
  final List<String> completedQuests;

  const SessionReward({this.coinsEarned = 0, this.completedQuests = const []});
}

class ProgressStore {
  static const _kTutorial = 'tutorial_done';
  static const _kCorrect = 'total_correct';
  static const _kHigh = 'high_score';
  static const _kRecent = 'recent_puzzle_ids';
  static const _kSound = 'sound_enabled';
  static const _kShifts = 'shifts_played';
  static const _kMaxTier = 'max_tier_played';
  static const _recentLimit = 20;

  static const _kCoins = 'coins';
  static const _kUpShelf = 'up_shelf';
  static const _kUpSign = 'up_sign';
  static const _kUpCounter = 'up_counter';

  static const _kLastDay = 'last_play_day';
  static const _kStreak = 'streak_days';
  static const _kDailyDate = 'daily_date';
  static const _kDailyCorrect = 'daily_correct';
  static const _kDailyNew = 'daily_new';
  static const _kDailyBest = 'daily_best';
  static const _kDailyClaimed = 'daily_claimed';

  static const _kHighBlitz = 'high_blitz';
  static const _kHighEndless = 'high_endless';
  static const _kBestEndless = 'best_endless_count';

  final SharedPreferences _prefs;

  ProgressStore(this._prefs);

  static Future<ProgressStore> load() async =>
      ProgressStore(await SharedPreferences.getInstance());

  bool get tutorialDone => _prefs.getBool(_kTutorial) ?? false;
  Future<void> setTutorialDone(bool value) => _prefs.setBool(_kTutorial, value);

  int get totalCorrect => _prefs.getInt(_kCorrect) ?? 0;
  Future<void> addCorrect(int count) =>
      _prefs.setInt(_kCorrect, totalCorrect + count);

  int get highScore => _prefs.getInt(_kHigh) ?? 0;
  Future<void> setHighScore(int value) => _prefs.setInt(_kHigh, value);

  int get shiftsPlayed => _prefs.getInt(_kShifts) ?? 0;
  Future<void> setShiftsPlayed(int value) => _prefs.setInt(_kShifts, value);

  int get maxTierPlayed => _prefs.getInt(_kMaxTier) ?? 0;
  Future<void> setMaxTierPlayed(int value) => _prefs.setInt(_kMaxTier, value);

  bool get soundEnabled => _prefs.getBool(_kSound) ?? true;
  Future<void> setSoundEnabled(bool value) => _prefs.setBool(_kSound, value);

  List<String> get recentPuzzleIds => _prefs.getStringList(_kRecent) ?? const [];

  Future<void> pushRecentPuzzleIds(List<String> ids) async {
    final merged = [...ids.reversed, ...recentPuzzleIds];
    final unique = <String>[];
    for (final id in merged) {
      if (!unique.contains(id)) unique.add(id);
    }
    await _prefs.setStringList(_kRecent, unique.take(_recentLimit).toList());
  }

  int get unlockedTier {
    final correct = totalCorrect;
    if (correct >= 30) return 3;
    if (correct >= 15) return 2;
    if (correct >= 5) return 1;
    return 0;
  }

  int get unlockedItemCount => 12 + 6 * unlockedTier;

  // ---------------- Xu & nâng cấp tiệm ----------------

  int get coins => _prefs.getInt(_kCoins) ?? 0;
  Future<void> addCoins(int value) =>
      _prefs.setInt(_kCoins, coins + value);

  Future<bool> spendCoins(int value) async {
    if (coins < value) return false;
    await _prefs.setInt(_kCoins, coins - value);
    return true;
  }

  int upgradeLevel(String kind) => switch (kind) {
        UpgradeKind.shelf => _prefs.getInt(_kUpShelf) ?? 0,
        UpgradeKind.sign => _prefs.getInt(_kUpSign) ?? 0,
        UpgradeKind.counter => _prefs.getInt(_kUpCounter) ?? 0,
        _ => 0,
      };

  int upgradeCost(String kind) => 40 + upgradeLevel(kind) * 40;

  /// Quầy thu ngân: +10% xu mỗi cấp.
  double get coinMultiplier => 1 + 0.10 * upgradeLevel(UpgradeKind.counter);

  /// Kệ hàng: +2 giây mỗi khách mỗi cấp.
  int get timeBonus => 2 * upgradeLevel(UpgradeKind.shelf);

  Future<bool> upgrade(String kind) async {
    final level = upgradeLevel(kind);
    if (level >= upgradeMaxLevel) return false;
    final ok = await spendCoins(upgradeCost(kind));
    if (!ok) return false;
    final key = switch (kind) {
      UpgradeKind.shelf => _kUpShelf,
      UpgradeKind.sign => _kUpSign,
      UpgradeKind.counter => _kUpCounter,
      _ => _kUpShelf,
    };
    await _prefs.setInt(key, level + 1);
    return true;
  }

  // ---------------- Nhiệm vụ ngày & streak ----------------

  int get streakDays => _prefs.getInt(_kStreak) ?? 0;
  int get dailyCorrect => _prefs.getInt(_kDailyCorrect) ?? 0;
  int get dailyNewItems => _prefs.getInt(_kDailyNew) ?? 0;
  int get dailyBestScore => _prefs.getInt(_kDailyBest) ?? 0;
  List<String> get dailyClaimed => _prefs.getStringList(_kDailyClaimed) ?? const [];

  int get highScoreBlitz => _prefs.getInt(_kHighBlitz) ?? 0;
  Future<void> setHighScoreBlitz(int v) => _prefs.setInt(_kHighBlitz, v);

  int get highScoreEndless => _prefs.getInt(_kHighEndless) ?? 0;
  Future<void> setHighScoreEndless(int v) => _prefs.setInt(_kHighEndless, v);

  int get bestEndlessCount => _prefs.getInt(_kBestEndless) ?? 0;
  Future<void> setBestEndlessCount(int v) => _prefs.setInt(_kBestEndless, v);

  static String _dayKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  /// Ghi nhận kết quả một phiên: cộng xu, cập nhật nhiệm vụ ngày, streak,
  /// và thưởng xu khi hoàn thành nhiệm vụ (mỗi nhiệm vụ thưởng 1 lần/ngày).
  Future<SessionReward> registerSession({
    required int correct,
    required int newItems,
    required int score,
    required GameMode mode,
  }) async {
    final now = DateTime.now();
    final today = _dayKey(now);
    if (_prefs.getString(_kDailyDate) != today) {
      await _prefs.setString(_kDailyDate, today);
      await _prefs.setInt(_kDailyCorrect, 0);
      await _prefs.setInt(_kDailyNew, 0);
      await _prefs.setInt(_kDailyBest, 0);
      await _prefs.setStringList(_kDailyClaimed, []);
    }

    var coinsEarned = (correct * 10 * coinMultiplier).round();
    await addCoins(coinsEarned);

    final dc = (_prefs.getInt(_kDailyCorrect) ?? 0) + correct;
    final dn = (_prefs.getInt(_kDailyNew) ?? 0) + newItems;
    final prevBest = _prefs.getInt(_kDailyBest) ?? 0;
    final db = score > prevBest ? score : prevBest;
    await _prefs.setInt(_kDailyCorrect, dc);
    await _prefs.setInt(_kDailyNew, dn);
    await _prefs.setInt(_kDailyBest, db);

    final last = _prefs.getString(_kLastDay);
    if (last != today) {
      var streak = _prefs.getInt(_kStreak) ?? 0;
      final yesterday = _dayKey(now.subtract(const Duration(days: 1)));
      streak = last == yesterday ? streak + 1 : 1;
      await _prefs.setString(_kLastDay, today);
      await _prefs.setInt(_kStreak, streak);
    }

    final claimed = List<String>.of(_prefs.getStringList(_kDailyClaimed) ?? []);
    final done = <String>[];
    Future<void> award(String id, int reward, String label) async {
      if (claimed.contains(id)) return;
      claimed.add(id);
      coinsEarned += reward;
      await addCoins(reward);
      done.add(label);
    }

    if (dc >= 10) await award('q1', 30, 'Phục vụ 10 khách');
    if (db >= 400) await award('q2', 50, 'Một ca đạt 400 điểm');
    if (dn >= 1) await award('q3', 40, 'Mở món mới');
    await _prefs.setStringList(_kDailyClaimed, claimed);

    if (mode == GameMode.blitz && score > highScoreBlitz) {
      await setHighScoreBlitz(score);
    }
    if (mode == GameMode.endless) {
      if (score > highScoreEndless) await setHighScoreEndless(score);
      if (correct > bestEndlessCount) await setBestEndlessCount(correct);
    }

    return SessionReward(coinsEarned: coinsEarned, completedQuests: done);
  }
}
