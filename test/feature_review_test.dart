import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vui/screens/settings_screen.dart';
import 'package:vui/services/progress_store.dart';

Future<ProgressStore> _store([Map<String, Object> seed = const {}]) async {
  SharedPreferences.setMockInitialValues(seed);
  return ProgressStore(await SharedPreferences.getInstance());
}

void main() {
  group('ProgressStore.resetProgress', () {
    test('xoa tien trinh nhung giu tuy chon am thanh', () async {
      final s = await _store({
        'total_correct': 25,
        'coins': 500,
        'unlocked_tier_placeholder': 0,
        'music_enabled': true,
        'sfx_enabled': false,
      });
      await s.addCoins(0); // no-op, ensure store usable
      expect(s.totalCorrect, 25);
      expect(s.coins, 500);

      await s.resetProgress();

      expect(s.totalCorrect, 0);
      expect(s.coins, 0);
      // Tuỳ chọn âm thanh phải được giữ nguyên.
      expect(s.musicEnabled, isTrue);
      expect(s.sfxEnabled, isFalse);
    });

    test('languageOrNull null mac dinh, setLanguage luu lua chon', () async {
      final s = await _store();
      expect(s.languageOrNull, isNull);
      await s.setLanguage('en');
      expect(s.languageOrNull, 'en');
    });
  });

  group('SettingsScreen', () {
    testWidgets('hien du cac muc va dialog dat lai', (tester) async {
      final s = await _store();
      await tester.pumpWidget(MaterialApp(home: SettingsScreen(store: s)));

      expect(find.text('Ngôn ngữ'), findsOneWidget);
      expect(find.text('Nhạc nền'), findsOneWidget);
      expect(find.text('Hiệu ứng âm'), findsOneWidget);
      expect(find.text('Rung phản hồi'), findsOneWidget);

      final reset = find.text('Đặt lại tiến trình chơi');
      await tester.scrollUntilVisible(reset, 200,
          scrollable: find.byType(Scrollable).first);
      expect(reset, findsOneWidget);

      await tester.tap(reset);
      await tester.pumpAndSettle();
      expect(find.text('Đặt lại tiến trình?'), findsOneWidget);
      expect(find.text('Huỷ'), findsOneWidget);
      expect(find.text('Đặt lại'), findsOneWidget);
    });
  });
}
