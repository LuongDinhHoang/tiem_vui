import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import '../models/game_mode.dart';

typedef AnalyticsEventLogger = void Function(
  String name,
  Map<String, Object> parameters,
);

/// Dịch vụ gom Firebase Analytics + Crashlytics.
///
/// An toàn khi chưa có file cấu hình Firebase (`google-services.json` /
/// `GoogleService-Info.plist`): nếu `Firebase.initializeApp()` lỗi, service sẽ
/// chuyển sang chế độ no-op và log debug thay vì làm crash ứng dụng.
class AnalyticsService {
  AnalyticsService._();

  static bool _ready = false;
  static FirebaseAnalytics? _analytics;

  /// Hook cho unit test để kiểm tra event & tham số mà không cần Firebase thật.
  @visibleForTesting
  static AnalyticsEventLogger? testLogger;

  static bool get isReady => _ready;

  /// Navigator observer cho `MaterialApp.navigatorObservers` (nếu đã sẵn sàng).
  static FirebaseAnalyticsObserver? get observer {
    final analytics = _analytics;
    if (!_ready || analytics == null) return null;
    return FirebaseAnalyticsObserver(analytics: analytics);
  }

  /// Khởi tạo Firebase Core, Analytics và Crashlytics.
  ///
  /// Gọi sau `WidgetsFlutterBinding.ensureInitialized()` trong `main()`.
  static Future<void> init() async {
    if (_ready) return;
    try {
      await Firebase.initializeApp();
      _analytics = FirebaseAnalytics.instance;
      _ready = true;

      if (_supportsCrashlytics) {
        final crashlytics = FirebaseCrashlytics.instance;
        await crashlytics.setCrashlyticsCollectionEnabled(!kDebugMode);
        FlutterError.onError = (details) {
          FlutterError.presentError(details);
          crashlytics.recordFlutterFatalError(details);
        };
        PlatformDispatcher.instance.onError = (error, stack) {
          crashlytics.recordError(error, stack, fatal: true);
          return true;
        };
      }
      debugPrint('[ANALYTICS] Firebase initialized');
    } catch (error) {
      _ready = false;
      _analytics = null;
      debugPrint(
        '[ANALYTICS] Firebase not configured yet (running in no-op mode): $error',
      );
    }
  }

  static bool get _supportsCrashlytics =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  /// Ghi nhận lỗi không fatal (hoặc fatal) lên Crashlytics.
  static Future<void> recordError(
    Object error,
    StackTrace? stack, {
    String? reason,
    bool fatal = false,
  }) async {
    if (!_ready || !_supportsCrashlytics) return;
    try {
      await FirebaseCrashlytics.instance.recordError(
        error,
        stack,
        reason: reason,
        fatal: fatal,
      );
    } catch (e) {
      debugPrint('[ANALYTICS] recordError failed: $e');
    }
  }

  static Future<void> _logEvent(
    String name, [
    Map<String, Object> parameters = const {},
  ]) async {
    testLogger?.call(name, parameters);
    final analytics = _analytics;
    if (!_ready || analytics == null) return;
    try {
      await analytics.logEvent(name: name, parameters: parameters);
    } catch (e) {
      debugPrint('[ANALYTICS] logEvent($name) failed: $e');
    }
  }

  // ---------------- Core Events ----------------

  /// Người chơi hoàn thành màn hướng dẫn.
  static Future<void> logTutorialComplete() => _logEvent('tutorial_complete');

  /// Người chơi chọn chế độ chơi từ màn hình chính.
  static Future<void> logModeSelect({required GameMode mode}) =>
      _logEvent('mode_select', {'mode': mode.name});

  /// Bắt đầu một ca / phiên chơi.
  static Future<void> logShiftStart({
    required GameMode mode,
    required int tier,
    bool isTutorial = false,
  }) =>
      _logEvent('shift_start', {
        'mode': mode.name,
        'tier': tier,
        'is_tutorial': isTutorial ? 1 : 0,
      });

  /// Kết thúc một ca / phiên chơi.
  static Future<void> logShiftEnd({
    required GameMode mode,
    required int score,
    required int correct,
    required int total,
    required int stars,
    required bool record,
    required int newItems,
    required int coinsEarned,
    required int vipServed,
  }) =>
      _logEvent('shift_end', {
        'mode': mode.name,
        'score': score,
        'correct': correct,
        'total': total,
        'stars': stars,
        'is_record': record ? 1 : 0,
        'new_items': newItems,
        'coins_earned': coinsEarned,
        'vip_served': vipServed,
      });

  /// Người chơi xem xong quảng cáo có thưởng (sẵn sàng gọi khi gắn AdMob).
  static Future<void> logAdRewardedWatched({
    required String placement,
    int? rewardAmount,
  }) =>
      _logEvent('ad_rewarded_watched', {
        'placement': placement,
        if (rewardAmount != null) 'reward_amount': rewardAmount,
      });

  /// Người chơi mua gói IAP thành công (sẵn sàng gọi khi gắn In-App Purchase).
  static Future<void> logIapPurchase({
    required String productId,
    required double price,
    required String currency,
  }) =>
      _logEvent('iap_purchase', {
        'product_id': productId,
        'price': price,
        'currency': currency,
      });

  /// Người chơi mở khóa tier hàng mới.
  static Future<void> logUnlockTier({
    required int tier,
    required int totalUnlockedItems,
  }) =>
      _logEvent('unlock_tier', {
        'tier': tier,
        'total_unlocked_items': totalUnlockedItems,
      });
}
