import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Dịch vụ nhắc nhẹ mở quán (trưa 12:30 & tối 19:30) để giữ streak ngày.
/// Tự bỏ qua an toàn khi chạy test, web, hoặc thiết bị không hỗ trợ.
class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static const _channelId = 'tiem_ba_tu_reminders';
  static const _channelName = 'Nhắc mở quán';
  static const _channelDesc = 'Nhắc nhẹ giờ nghỉ trưa và buổi tối để giữ chuỗi ngày.';

  static const _lunchId = 1001;
  static const _eveningId = 1002;

  static bool get _isSupportedPlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  static Future<void> init() async {
    if (_initialized || !_isSupportedPlatform) return;
    try {
      tz.initializeTimeZones();
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const settings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );
      await _plugin.initialize(settings);
      _initialized = true;
    } catch (e) {
      debugPrint('[NOTIFY] init skipped: $e');
    }
  }

  /// Yêu cầu quyền thông báo trên Android 13+ / iOS.
  static Future<bool> requestPermission() async {
    if (!_isSupportedPlatform) return false;
    await init();
    if (!_initialized) return false;
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final android = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        return await android?.requestNotificationsPermission() ?? true;
      }
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final ios = _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
        return await ios?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
    } catch (e) {
      debugPrint('[NOTIFY] requestPermission failed: $e');
    }
    return false;
  }

  /// Áp dụng bật/tắt nhắc mở quán hàng ngày (12:30 trưa và 19:30 tối).
  static Future<void> syncReminders({
    required bool enabled,
    int streakDays = 0,
    bool requestIfNeeded = false,
  }) async {
    if (!_isSupportedPlatform) return;
    await init();
    if (!_initialized) return;

    try {
      await _plugin.cancel(_lunchId);
      await _plugin.cancel(_eveningId);
      if (!enabled) return;

      if (requestIfNeeded) {
        await requestPermission();
      }

      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(),
      );

      final lunchTime = _nextTimeOfDay(12, 30);
      final eveningTime = _nextTimeOfDay(19, 30);
      final eveningBody = streakDays > 0
          ? 'Khách đang đợi đầu hẻm, hôm nay bạn chưa mở quán! Giữ chuỗi $streakDays ngày nhé.'
          : 'Khách đang đợi đầu hẻm, hôm nay bạn chưa mở quán!';

      await _plugin.zonedSchedule(
        _lunchId,
        'Tiệm Bà Tư · Mở quán giờ trưa',
        'Khách đang đợi đầu hẻm, giờ nghỉ trưa ghé bán vài món nhé!',
        lunchTime,
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );

      await _plugin.zonedSchedule(
        _eveningId,
        'Tiệm Bà Tư · Đừng quên mở quán',
        eveningBody,
        eveningTime,
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (e) {
      debugPrint('[NOTIFY] schedule skipped: $e');
    }
  }

  static tz.TZDateTime _nextTimeOfDay(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
