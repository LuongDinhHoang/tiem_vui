import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';

import 'progress_store.dart';

/// Xin đánh giá 5 sao bằng native In-App Review.
///
/// Quy tắc:
/// - **Chỉ** kích hoạt khi người chơi vừa đạt **ca 3 sao** HOẶC **mở khóa tier mới**.
/// - Có thời gian nghỉ (cooldown) tối thiểu [_cooldownDays] ngày giữa hai lần gọi
///   để tránh làm phiền người chơi và tuân thủ hạn mức của App Store / Play Store.
class ReviewService {
  ReviewService._();

  static const int _cooldownDays = 30;

  /// Hook cho unit test để giả lập lời gọi native review.
  @visibleForTesting
  static Future<void> Function()? testRequester;

  /// Trả về `true` nếu đủ điều kiện và đã gửi yêu cầu hiện popup đánh giá.
  static Future<bool> maybeRequestReview({
    required ProgressStore store,
    required bool achievedThreeStars,
    required bool unlockedNewTier,
    DateTime? now,
  }) async {
    if (!achievedThreeStars && !unlockedNewTier) return false;

    final current = now ?? DateTime.now();
    final lastDay = store.lastReviewRequestDate;
    if (lastDay != null) {
      final elapsed = current.difference(lastDay).inDays;
      if (elapsed < _cooldownDays) return false;
    }

    try {
      final requester = testRequester;
      if (requester != null) {
        await requester();
        await store.markReviewRequested(current);
        return true;
      }

      if (kIsWeb) return false;
      final inAppReview = InAppReview.instance;
      if (!await inAppReview.isAvailable()) return false;
      await inAppReview.requestReview();
      await store.markReviewRequested(current);
      return true;
    } catch (error) {
      debugPrint('[REVIEW] requestReview failed: $error');
      return false;
    }
  }
}
