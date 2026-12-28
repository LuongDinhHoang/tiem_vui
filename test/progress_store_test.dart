import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vui/models/game_mode.dart';
import 'package:vui/services/progress_store.dart';

Future<ProgressStore> _store() async {
  SharedPreferences.setMockInitialValues({});
  return ProgressStore(await SharedPreferences.getInstance());
}

void main() {
  setUp(() => ProgressStore.unlockOverride = false);
  tearDown(() => ProgressStore.unlockOverride = null);

  test('registerSession cong xu va mo nhiem vu 10 khach', () async {
    final s = await _store();
    final r = await s.registerSession(
        correct: 10, newItems: 0, score: 300, mode: GameMode.shift);
    // 10*10 = 100 + thuong q1 (30)
    expect(s.coins, 130);
    expect(r.coinsEarned, 130);
    expect(r.completedQuests, contains('Phục vụ 10 khách'));
  });

  test('nhiem vu mo mon moi thuong 40 xu', () async {
    final s = await _store();
    final r = await s.registerSession(
        correct: 2, newItems: 1, score: 250, mode: GameMode.shift);
    expect(r.completedQuests, contains('Mở món mới'));
    expect(s.coins, 2 * 10 + 40);
  });

  test('spendCoins tu choi khi thieu', () async {
    final s = await _store();
    await s.addCoins(30);
    expect(await s.spendCoins(50), isFalse);
    expect(s.coins, 30);
    expect(await s.spendCoins(20), isTrue);
    expect(s.coins, 10);
  });

  test('nang cap tang level va tru xu dung gia', () async {
    final s = await _store();
    await s.addCoins(200);
    expect(s.upgradeLevel(UpgradeKind.shelf), 0);
    expect(s.upgradeCost(UpgradeKind.shelf), 40);
    expect(await s.upgrade(UpgradeKind.shelf), isTrue);
    expect(s.upgradeLevel(UpgradeKind.shelf), 1);
    expect(s.coins, 160);
    expect(s.upgradeCost(UpgradeKind.shelf), 80);
  });

  test('ky luc blitz cap nhat khi diem cao hon', () async {
    final s = await _store();
    await s.registerSession(
        correct: 3, newItems: 0, score: 300, mode: GameMode.blitz);
    expect(s.highScoreBlitz, 300);
    await s.registerSession(
        correct: 2, newItems: 0, score: 100, mode: GameMode.blitz);
    expect(s.highScoreBlitz, 300);
  });

  test('quay thu ngan tang 10% xu moi cap', () async {
    final s = await _store();
    await s.addCoins(40);
    expect(await s.upgrade(UpgradeKind.counter), isTrue); // cap 1
    final r = await s.registerSession(
        correct: 10, newItems: 0, score: 300, mode: GameMode.blitz);
    // 10*10*1.1 = 110 + thuong q1 30 = 140
    expect(r.coinsEarned, 140);
  });

  test('nhiem vu ngay tu reset khi sang ngay moi', () async {
    SharedPreferences.setMockInitialValues({
      'daily_date': '2020-01-01',
      'daily_correct': 10,
      'daily_best': 500,
      'daily_new': 1,
      'daily_claimed': ['q1', 'q2', 'q3'],
    });
    final s = ProgressStore(await SharedPreferences.getInstance());
    expect(s.dailyCorrect, 0);
    expect(s.dailyBestScore, 0);
    expect(s.dailyNewItems, 0);
    expect(s.dailyClaimed, isEmpty);
  });

  test('mo du 40 mon -> q3 chuyen sang chuoi 3 cau dung lien tiep', () async {
    final s = await _store();
    await s.addCorrect(70);
    expect(s.useStreakQuest, isTrue);
    final r = await s.registerSession(
      correct: 3,
      newItems: 0,
      score: 300,
      mode: GameMode.shift,
      bestStreak: 3,
    );
    expect(r.completedQuests, contains('Chuỗi 3 câu đúng liên tiếp'));
    expect(s.coins, 3 * 10 + 40);
  });

  test('cai dat nhac nen, hieu ung va rung doc lap', () async {
    final s = await _store();
    expect(s.musicEnabled, isTrue);
    expect(s.sfxEnabled, isTrue);
    expect(s.hapticEnabled, isTrue);
    await s.setMusicEnabled(false);
    expect(s.musicEnabled, isFalse);
    expect(s.sfxEnabled, isTrue);
    expect(s.anyAudioEnabled, isTrue);
    await s.setSfxEnabled(false);
    expect(s.anyAudioEnabled, isFalse);
  });

  test('recordPuzzleOutcome theo doi cau sai va xoa khi tra loi dung', () async {
    final s = await _store();
    await s.recordPuzzleOutcome('p1', correct: false);
    await s.recordPuzzleOutcome('p2', correct: false);
    await s.recordPuzzleOutcome('p2', correct: false);
    expect(s.wrongPuzzleCount, 2);
    expect(s.topWrongPuzzleIds, ['p2', 'p1']);

    await s.recordPuzzleOutcome('p1', correct: true);
    expect(s.wrongPuzzleCount, 1);
    expect(s.topWrongPuzzleIds, ['p2']);
  });

  test('vipServed thuong them xu va 12 huy hieu co the nhan thuong', () async {
    final s = await _store();
    await s.addCorrect(1);
    final r = await s.registerSession(
      correct: 5,
      newItems: 0,
      score: 520,
      mode: GameMode.shift,
      bestStreak: 5,
      attempts: 5,
      vipServed: 1,
      threeStars: true,
    );
    // (5 + 1 VIP) * 10 = 60 + q2 (50) = 110
    expect(r.coinsEarned, 110);
    expect(s.totalVipServed, 1);
    expect(s.threeStarShifts, 1);
    expect(s.bestStreakAllTime, 5);
    expect(s.allBadges.length, 12);
    expect(s.unclaimedBadgeCount, greaterThanOrEqualTo(3));

    final beforeCoins = s.coins;
    final bonus = await s.claimAllBadges();
    expect(bonus, greaterThan(0));
    expect(s.coins, beforeCoins + bonus);
    expect(s.unclaimedBadgeCount, 0);
    expect(await s.claimAllBadges(), 0);
  });

  test('do chinh xac tinh dung cho ca che do choi nhanh va vo tan', () async {
    final s = await _store();
    await s.registerSession(
      correct: 8,
      newItems: 0,
      score: 400,
      mode: GameMode.blitz,
      attempts: 10,
    );
    expect(s.accuracy, closeTo(0.8, 0.001));
  });
}
