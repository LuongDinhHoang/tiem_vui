import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_mode.dart';
import '../models/shop_cosmetic.dart';
import '../l10n/strings.dart';
import '../constants.dart';

class BadgeInfo {
  final String id;
  final String emoji;
  final String label;
  final String requirement;
  final int rewardCoins;
  final bool unlocked;
  final bool claimed;

  const BadgeInfo({
    required this.id,
    required this.emoji,
    required this.label,
    required this.requirement,
    required this.rewardCoins,
    required this.unlocked,
    required this.claimed,
  });
}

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
  static const _kDailyStreak = 'daily_best_streak';
  static const _kDailyClaimed = 'daily_claimed';

  static const _kMusic = 'music_enabled';
  static const _kSfx = 'sfx_enabled';
  static const _kHaptic = 'haptic_enabled';
  static const _kGreetedDay = 'greeted_day';

  static const _kHighBlitz = 'high_blitz';
  static const _kHighEndless = 'high_endless';
  static const _kBestEndless = 'best_endless_count';

  static const _kTotalAttempts = 'total_attempts';
  static const _kTotalCorrectAll = 'total_correct_all';
  static const _kBestStreakAll = 'best_streak_all';
  static const _kThreeStars = 'three_star_shifts';
  static const _kVipServed = 'vip_served';
  static const _kWrongMap = 'wrong_puzzle_counts';
  static const _kClaimedBadges = 'claimed_badges';
  static const _kLang = 'language';
  static const _kReminder = 'reminder_enabled';

  // Daily Challenge (cố định 5 câu mỗi ngày)
  static const _kDcDate = 'daily_challenge_date';
  static const _kDcScore = 'daily_challenge_score';
  static const _kDcPattern = 'daily_challenge_pattern';
  static const _kDcStreak = 'daily_challenge_streak';

  // Trang trí tiệm (cosmetics)
  static const _kOwnedCosmetics = 'owned_cosmetics';
  static const _kActiveTile = 'active_tile_theme';
  static const _kActiveDecor = 'active_decor_ids';
  static const _kLastReviewDay = 'last_review_request_day';

  final SharedPreferences _prefs;

  ProgressStore(this._prefs);

  /// Cho phép test tắt cờ unlock-all. null = theo hằng [kUnlockEverything].
  static bool? unlockOverride;
  bool get _unlockAll => unlockOverride ?? kUnlockEverything;

  /// Ngôn ngữ user đã chọn tay (null nếu chưa từng chọn → app theo ngôn ngữ máy).
  String? get languageOrNull => _prefs.getString(_kLang);
  String get language => languageOrNull ?? 'vi';
  Future<void> setLanguage(String value) => _prefs.setString(_kLang, value);

  static Future<ProgressStore> load() async =>
      ProgressStore(await SharedPreferences.getInstance());

  /// Xoá toàn bộ tiến trình chơi (xu, cấp mở khoá, huy hiệu, kỷ lục, streak,
  /// câu sai...). Giữ nguyên tuỳ chọn âm thanh & rung.
  Future<void> resetProgress() async {
    const progressKeys = [
      _kTutorial, _kCorrect, _kHigh, _kRecent, _kShifts, _kMaxTier,
      _kCoins, _kUpShelf, _kUpSign, _kUpCounter,
      _kLastDay, _kStreak, _kDailyDate, _kDailyCorrect, _kDailyNew,
      _kDailyBest, _kDailyStreak, _kDailyClaimed, _kGreetedDay,
      _kHighBlitz, _kHighEndless, _kBestEndless,
      _kTotalAttempts, _kTotalCorrectAll, _kBestStreakAll,
      _kThreeStars, _kVipServed, _kWrongMap, _kClaimedBadges,
      _kDcDate, _kDcScore, _kDcPattern, _kDcStreak,
      _kOwnedCosmetics, _kActiveTile, _kActiveDecor,
    ];
    for (final key in progressKeys) {
      await _prefs.remove(key);
    }
    activeTileTheme.value = 'default';
  }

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

  bool get musicEnabled => _prefs.getBool(_kMusic) ?? soundEnabled;
  Future<void> setMusicEnabled(bool value) => _prefs.setBool(_kMusic, value);

  bool get sfxEnabled => _prefs.getBool(_kSfx) ?? soundEnabled;
  Future<void> setSfxEnabled(bool value) => _prefs.setBool(_kSfx, value);

  bool get hapticEnabled => _prefs.getBool(_kHaptic) ?? soundEnabled;
  Future<void> setHapticEnabled(bool value) => _prefs.setBool(_kHaptic, value);

  bool get reminderEnabled => _prefs.getBool(_kReminder) ?? true;
  Future<void> setReminderEnabled(bool value) =>
      _prefs.setBool(_kReminder, value);

  bool get anyAudioEnabled => musicEnabled || sfxEnabled;

  bool get greetedToday => _prefs.getString(_kGreetedDay) == _todayKey;
  Future<void> markGreetedToday() => _prefs.setString(_kGreetedDay, _todayKey);

  /// Ngày gần nhất đã gọi popup In-App Review (null nếu chưa từng gọi).
  DateTime? get lastReviewRequestDate {
    final raw = _prefs.getString(_kLastReviewDay);
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }

  Future<void> markReviewRequested([DateTime? when]) =>
      _prefs.setString(_kLastReviewDay, _dayKey(when ?? DateTime.now()));

  List<String> get recentPuzzleIds => _prefs.getStringList(_kRecent) ?? const [];

  Future<void> pushRecentPuzzleIds(List<String> ids) async {
    final merged = [...ids.reversed, ...recentPuzzleIds];
    final unique = <String>[];
    for (final id in merged) {
      if (!unique.contains(id)) unique.add(id);
    }
    await _prefs.setStringList(_kRecent, unique.take(_recentLimit).toList());
  }

  /// Ngưỡng lượt-đúng tối thiểu để đạt từng tier (index = tier).
  static const tierThresholds = [0, 10, 25, 45, 70];

  int get unlockedTier {
    if (_unlockAll) return tierThresholds.length - 1;
    final correct = totalCorrect;
    for (var i = tierThresholds.length - 1; i >= 1; i--) {
      if (correct >= tierThresholds[i]) return i;
    }
    return 0;
  }

  static const _unlockedCounts = [12, 18, 24, 30, 40];
  int get unlockedItemCount => _unlockedCounts[unlockedTier.clamp(0, 4)];
  bool get allItemsUnlocked => unlockedItemCount >= 40;

  // ---------------- Xu & nâng cấp tiệm ----------------

  int get coins => _prefs.getInt(_kCoins) ?? 0;
  Future<void> addCoins(int value) =>
      _prefs.setInt(_kCoins, coins + value);

  Future<bool> spendCoins(int value) async {
    if (coins < value) return false;
    await _prefs.setInt(_kCoins, coins - value);
    return true;
  }

  int upgradeLevel(String kind) {
    if (_unlockAll) return upgradeMaxLevel;
    return switch (kind) {
      UpgradeKind.shelf => _prefs.getInt(_kUpShelf) ?? 0,
      UpgradeKind.sign => _prefs.getInt(_kUpSign) ?? 0,
      UpgradeKind.counter => _prefs.getInt(_kUpCounter) ?? 0,
      _ => 0,
    };
  }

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

  String get _todayKey => _dayKey(DateTime.now());
  bool get _isDailyCurrent => _prefs.getString(_kDailyDate) == _todayKey;

  int get streakDays => _prefs.getInt(_kStreak) ?? 0;
  int get dailyCorrect =>
      _isDailyCurrent ? (_prefs.getInt(_kDailyCorrect) ?? 0) : 0;
  int get dailyNewItems =>
      _isDailyCurrent ? (_prefs.getInt(_kDailyNew) ?? 0) : 0;
  int get dailyBestScore =>
      _isDailyCurrent ? (_prefs.getInt(_kDailyBest) ?? 0) : 0;
  int get dailyBestStreak =>
      _isDailyCurrent ? (_prefs.getInt(_kDailyStreak) ?? 0) : 0;
  List<String> get dailyClaimed =>
      _isDailyCurrent ? (_prefs.getStringList(_kDailyClaimed) ?? const []) : const [];

  /// Khi đã mở hết 40 món (và hôm nay không mở thêm món nào), nhiệm vụ 3
  /// tự chuyển sang "Chuỗi 3 câu đúng liên tiếp" để người chơi vẫn làm được.
  bool get useStreakQuest => allItemsUnlocked && dailyNewItems == 0;

  int get highScoreBlitz => _prefs.getInt(_kHighBlitz) ?? 0;
  Future<void> setHighScoreBlitz(int v) => _prefs.setInt(_kHighBlitz, v);

  int get highScoreEndless => _prefs.getInt(_kHighEndless) ?? 0;
  Future<void> setHighScoreEndless(int v) => _prefs.setInt(_kHighEndless, v);

  int get bestEndlessCount => _prefs.getInt(_kBestEndless) ?? 0;
  Future<void> setBestEndlessCount(int v) => _prefs.setInt(_kBestEndless, v);

  // ---------------- Thống kê, câu hay sai & huy hiệu ----------------

  int get totalCorrectAll {
    final stored = _prefs.getInt(_kTotalCorrectAll) ?? 0;
    return stored < totalCorrect ? totalCorrect : stored;
  }

  int get totalAttempts {
    final stored = _prefs.getInt(_kTotalAttempts) ?? 0;
    return stored < totalCorrectAll ? totalCorrectAll : stored;
  }

  double get accuracy =>
      totalAttempts == 0 ? 0 : (totalCorrectAll / totalAttempts).clamp(0.0, 1.0);

  int get bestStreakAllTime => _prefs.getInt(_kBestStreakAll) ?? 0;
  int get threeStarShifts => _prefs.getInt(_kThreeStars) ?? 0;
  int get totalVipServed => _prefs.getInt(_kVipServed) ?? 0;

  int get totalUpgradeLevels =>
      upgradeLevel(UpgradeKind.shelf) +
      upgradeLevel(UpgradeKind.sign) +
      upgradeLevel(UpgradeKind.counter);

  Map<String, int> get wrongPuzzleCounts {
    final raw = _prefs.getString(_kWrongMap);
    if (raw == null || raw.isEmpty) return const {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, (v as num).toInt()));
    } catch (_) {
      return const {};
    }
  }

  int get wrongPuzzleCount => wrongPuzzleCounts.length;

  /// Danh sách ID câu sai nhiều nhất trước (dùng cho chế độ Ôn câu sai).
  List<String> get topWrongPuzzleIds {
    final entries = wrongPuzzleCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.map((e) => e.key).toList();
  }

  Future<void> recordPuzzleOutcome(String puzzleId, {required bool correct}) async {
    final map = Map<String, int>.of(wrongPuzzleCounts);
    if (correct) {
      final prev = map[puzzleId];
      if (prev != null) {
        if (prev <= 1) {
          map.remove(puzzleId);
        } else {
          map[puzzleId] = prev - 1;
        }
        await _prefs.setString(_kWrongMap, jsonEncode(map));
      }
    } else {
      final next = (map[puzzleId] ?? 0) + 1;
      map[puzzleId] = next > 99 ? 99 : next;
      await _prefs.setString(_kWrongMap, jsonEncode(map));
    }
  }

  List<String> get claimedBadges =>
      _prefs.getStringList(_kClaimedBadges) ?? const [];

  List<BadgeInfo> get allBadges {
    final claimed = claimedBadges.toSet();
    final defs = <(String, String, String, String, int, bool)>[
      ('b_first', '🌟', s.badgeLabel('b_first'), s.badgeReq('b_first'), 10,
          totalCorrect >= 1),
      ('b_10', '👥', s.badgeLabel('b_10'), s.badgeReq('b_10'), 20,
          totalCorrect >= 10),
      ('b_100', '💯', s.badgeLabel('b_100'), s.badgeReq('b_100'), 50,
          totalCorrect >= 100),
      ('b_all_items', '🏪', s.badgeLabel('b_all_items'), s.badgeReq('b_all_items'), 60,
          unlockedItemCount >= 40),
      ('b_streak3', '🔥', s.badgeLabel('b_streak3'), s.badgeReq('b_streak3'), 30,
          streakDays >= 3),
      ('b_high500', '🏆', s.badgeLabel('b_high500'), s.badgeReq('b_high500'), 40,
          highScore >= 500),
      ('b_combo5', '⚡', s.badgeLabel('b_combo5'), s.badgeReq('b_combo5'), 30,
          bestStreakAllTime >= 5),
      ('b_3stars', '⭐', s.badgeLabel('b_3stars'), s.badgeReq('b_3stars'), 30,
          threeStarShifts >= 1),
      ('b_vip', '👑', s.badgeLabel('b_vip'), s.badgeReq('b_vip'), 40,
          totalVipServed >= 3),
      ('b_blitz', '⏱️', s.badgeLabel('b_blitz'), s.badgeReq('b_blitz'), 40,
          highScoreBlitz >= 500),
      ('b_endless', '❤️', s.badgeLabel('b_endless'), s.badgeReq('b_endless'), 40,
          bestEndlessCount >= 10),
      ('b_upgrade', '🔧', s.badgeLabel('b_upgrade'), s.badgeReq('b_upgrade'), 50,
          totalUpgradeLevels >= 6),
    ];
    return [
      for (final d in defs)
        BadgeInfo(
          id: d.$1,
          emoji: d.$2,
          label: d.$3,
          requirement: d.$4,
          rewardCoins: d.$5,
          unlocked: _unlockAll || d.$6,
          claimed: claimed.contains(d.$1),
        ),
    ];
  }

  int get unclaimedBadgeCount =>
      allBadges.where((b) => b.unlocked && !b.claimed).length;

  Future<int> claimBadge(String id) async {
    final badge = allBadges.where((b) => b.id == id).firstOrNull;
    if (badge == null || !badge.unlocked || badge.claimed) return 0;
    final claimed = List<String>.of(claimedBadges)..add(id);
    await _prefs.setStringList(_kClaimedBadges, claimed);
    await addCoins(badge.rewardCoins);
    return badge.rewardCoins;
  }

  Future<int> claimAllBadges() async {
    var total = 0;
    final claimed = List<String>.of(claimedBadges);
    for (final b in allBadges) {
      if (b.unlocked && !b.claimed) {
        claimed.add(b.id);
        total += b.rewardCoins;
      }
    }
    if (total > 0) {
      await _prefs.setStringList(_kClaimedBadges, claimed);
      await addCoins(total);
    }
    return total;
  }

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
    int bestStreak = 0,
    int attempts = 0,
    int vipServed = 0,
    bool threeStars = false,
  }) async {
    final now = DateTime.now();
    final today = _dayKey(now);
    if (_prefs.getString(_kDailyDate) != today) {
      await _prefs.setString(_kDailyDate, today);
      await _prefs.setInt(_kDailyCorrect, 0);
      await _prefs.setInt(_kDailyNew, 0);
      await _prefs.setInt(_kDailyBest, 0);
      await _prefs.setInt(_kDailyStreak, 0);
      await _prefs.setStringList(_kDailyClaimed, []);
    }

    final totalAtt = attempts > 0 ? attempts : correct;
    final prevCorrect = totalCorrectAll;
    final prevAttempts = totalAttempts;
    await _prefs.setInt(_kTotalCorrectAll, prevCorrect + correct);
    await _prefs.setInt(_kTotalAttempts, prevAttempts + totalAtt);
    if (bestStreak > bestStreakAllTime) {
      await _prefs.setInt(_kBestStreakAll, bestStreak);
    }
    if (vipServed > 0) {
      await _prefs.setInt(_kVipServed, totalVipServed + vipServed);
    }
    if (threeStars) {
      await _prefs.setInt(_kThreeStars, threeStarShifts + 1);
    }

    // Khách VIP thưởng thêm 10 xu mỗi lượt đúng (nhân theo quầy thu ngân).
    var coinsEarned = ((correct + vipServed) * 10 * coinMultiplier).round();
    await addCoins(coinsEarned);

    final dc = (_prefs.getInt(_kDailyCorrect) ?? 0) + correct;
    final dn = (_prefs.getInt(_kDailyNew) ?? 0) + newItems;
    final prevBest = _prefs.getInt(_kDailyBest) ?? 0;
    final db = score > prevBest ? score : prevBest;
    final prevStreak = _prefs.getInt(_kDailyStreak) ?? 0;
    final ds = bestStreak > prevStreak ? bestStreak : prevStreak;
    await _prefs.setInt(_kDailyCorrect, dc);
    await _prefs.setInt(_kDailyNew, dn);
    await _prefs.setInt(_kDailyBest, db);
    await _prefs.setInt(_kDailyStreak, ds);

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

    if (dc >= 10) await award('q1', 30, s.questServe10);
    if (db >= 400) await award('q2', 50, s.questScore400);
    if (useStreakQuest) {
      if (ds >= 3) await award('q3', 40, s.questStreak3);
    } else if (dn >= 1) {
      await award('q3', 40, s.questNewItem);
    }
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

  // ---------------- Thử thách hàng ngày (Daily Challenge) ----------------

  bool get dailyChallengeCompletedToday =>
      _prefs.getString(_kDcDate) == _todayKey;

  int get dailyChallengeScore =>
      dailyChallengeCompletedToday ? (_prefs.getInt(_kDcScore) ?? 0) : 0;

  List<String> get dailyChallengePattern => dailyChallengeCompletedToday
      ? (_prefs.getStringList(_kDcPattern) ?? const [])
      : const [];

  int get dailyChallengeStreak => _prefs.getInt(_kDcStreak) ?? 0;

  /// Lưu kết quả thử thách hàng ngày; thưởng thêm 30 xu ở lần hoàn thành đầu mỗi ngày.
  Future<int> saveDailyChallengeResult({
    required int score,
    required List<String> pattern,
  }) async {
    final now = DateTime.now();
    final today = _dayKey(now);
    final prevDate = _prefs.getString(_kDcDate);
    final firstTimeToday = prevDate != today;

    await _prefs.setString(_kDcDate, today);
    await _prefs.setInt(_kDcScore, score);
    await _prefs.setStringList(_kDcPattern, pattern);

    if (firstTimeToday) {
      final yesterday = _dayKey(now.subtract(const Duration(days: 1)));
      final nextStreak =
          prevDate == yesterday ? dailyChallengeStreak + 1 : 1;
      await _prefs.setInt(_kDcStreak, nextStreak);
      await addCoins(30);
      return 30;
    }
    return 0;
  }

  // ---------------- Trang trí tiệm (Cosmetics) ----------------

  Set<String> get ownedCosmetics {
    final raw = _prefs.getStringList(_kOwnedCosmetics) ?? const [];
    return {'default', ...raw};
  }

  String get activeTileColor => _prefs.getString(_kActiveTile) ?? 'default';

  Set<String> get activeDecor {
    final raw = _prefs.getStringList(_kActiveDecor) ?? const [];
    return raw.where(isCosmeticOwned).toSet();
  }

  bool isCosmeticOwned(String id) =>
      id == 'default' || _unlockAll || ownedCosmetics.contains(id);

  Future<bool> buyTileTheme(String id) async {
    final def = ShopCosmetics.tileById(id);
    if (!isCosmeticOwned(id)) {
      final ok = await spendCoins(def.cost);
      if (!ok) return false;
      final owned = ownedCosmetics..add(id);
      await _prefs.setStringList(_kOwnedCosmetics, owned.toList());
    }
    await _prefs.setString(_kActiveTile, id);
    activeTileTheme.value = id;
    return true;
  }

  Future<bool> buyOrToggleDecor(String id) async {
    final def = ShopCosmetics.decorItems.where((d) => d.id == id).firstOrNull;
    if (def == null) return false;
    if (!isCosmeticOwned(id)) {
      final ok = await spendCoins(def.cost);
      if (!ok) return false;
      final owned = ownedCosmetics..add(id);
      await _prefs.setStringList(_kOwnedCosmetics, owned.toList());
      final active = activeDecor..add(id);
      await _prefs.setStringList(_kActiveDecor, active.toList());
      return true;
    }
    final active = activeDecor;
    if (active.contains(id)) {
      active.remove(id);
    } else {
      active.add(id);
    }
    await _prefs.setStringList(_kActiveDecor, active.toList());
    return true;
  }
}
