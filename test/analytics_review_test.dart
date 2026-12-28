import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:vui/models/game_mode.dart';
import 'package:vui/services/analytics_service.dart';
import 'package:vui/services/progress_store.dart';
import 'package:vui/services/review_service.dart';

void main() {
  group('AnalyticsService', () {
    final logged = <(String, Map<String, Object>)>[];

    setUp(() {
      logged.clear();
      AnalyticsService.testLogger = (name, params) {
        logged.add((name, Map<String, Object>.of(params)));
      };
    });

    tearDown(() {
      AnalyticsService.testLogger = null;
    });

    test('logs all 7 core events with expected names and parameters', () async {
      await AnalyticsService.logTutorialComplete();
      await AnalyticsService.logModeSelect(mode: GameMode.blitz);
      await AnalyticsService.logShiftStart(
        mode: GameMode.shift,
        tier: 1,
        isTutorial: false,
      );
      await AnalyticsService.logShiftEnd(
        mode: GameMode.shift,
        score: 620,
        correct: 5,
        total: 5,
        stars: 3,
        record: true,
        newItems: 2,
        coinsEarned: 80,
        vipServed: 1,
      );
      await AnalyticsService.logAdRewardedWatched(
        placement: 'shift_end_x2',
        rewardAmount: 80,
      );
      await AnalyticsService.logIapPurchase(
        productId: 'remove_ads',
        price: 39000,
        currency: 'VND',
      );
      await AnalyticsService.logUnlockTier(
        tier: 2,
        totalUnlockedItems: 24,
      );

      expect(logged.map((e) => e.$1).toList(), [
        'tutorial_complete',
        'mode_select',
        'shift_start',
        'shift_end',
        'ad_rewarded_watched',
        'iap_purchase',
        'unlock_tier',
      ]);
      expect(logged[1].$2['mode'], 'blitz');
      expect(logged[3].$2['stars'], 3);
      expect(logged[3].$2['is_record'], 1);
      expect(logged[4].$2['placement'], 'shift_end_x2');
      expect(logged[5].$2['product_id'], 'remove_ads');
      expect(logged[6].$2['tier'], 2);
    });
  });

  group('ReviewService', () {
    late ProgressStore store;
    var requestCount = 0;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      store = await ProgressStore.load();
      requestCount = 0;
      ReviewService.testRequester = () async {
        requestCount++;
      };
    });

    tearDown(() {
      ReviewService.testRequester = null;
    });

    test('does not request when neither 3 stars nor new tier', () async {
      final triggered = await ReviewService.maybeRequestReview(
        store: store,
        achievedThreeStars: false,
        unlockedNewTier: false,
        now: DateTime(2026, 12, 28),
      );
      expect(triggered, isFalse);
      expect(requestCount, 0);
    });

    test('requests on 3 stars and respects 30-day cooldown', () async {
      final day0 = DateTime(2026, 12, 1);
      final first = await ReviewService.maybeRequestReview(
        store: store,
        achievedThreeStars: true,
        unlockedNewTier: false,
        now: day0,
      );
      expect(first, isTrue);
      expect(requestCount, 1);

      final tooSoon = await ReviewService.maybeRequestReview(
        store: store,
        achievedThreeStars: true,
        unlockedNewTier: true,
        now: day0.add(const Duration(days: 10)),
      );
      expect(tooSoon, isFalse);
      expect(requestCount, 1);

      final afterCooldown = await ReviewService.maybeRequestReview(
        store: store,
        achievedThreeStars: false,
        unlockedNewTier: true,
        now: day0.add(const Duration(days: 31)),
      );
      expect(afterCooldown, isTrue);
      expect(requestCount, 2);
    });
  });
}
