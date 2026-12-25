import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vui/models/game_mode.dart';
import 'package:vui/services/progress_store.dart';

Future<ProgressStore> _store() async {
  SharedPreferences.setMockInitialValues({});
  return ProgressStore(await SharedPreferences.getInstance());
}

void main() {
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
}
