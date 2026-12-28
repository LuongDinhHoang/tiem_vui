import 'package:flutter/material.dart';

import '../game_theme.dart';
import '../l10n/app_language.dart';
import '../l10n/strings.dart';
import '../widgets/retro/gach_bong_background.dart';

/// Màn hình Chính sách bảo mật song ngữ (VI/EN), xem được cả khi offline.
///
/// Khi phát hành lên Google Play / App Store, bạn vẫn cần một URL công khai
/// có nội dung tương ứng (ví dụ trên GitHub Pages, Notion, hoặc website riêng).
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isEn = appLanguage.value == 'en';
    final sections = isEn ? _sectionsEn : _sectionsVi;
    final updated = isEn ? 'Last updated: December 2026' : 'Cập nhật lần cuối: 12/2026';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: GameColors.paper,
        foregroundColor: GameColors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(
          s.privacyPolicy,
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 21,
            fontWeight: FontWeight.w800,
          ),
        ),
        shape: const Border(
          bottom: BorderSide(color: GameColors.woodDark, width: 3),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(5),
          child: Container(height: 5, color: GameColors.wood),
        ),
      ),
      body: GachBongBackground(
        child: LayoutBuilder(builder: (context, constraints) {
          final scale = uiScaleFor(constraints.biggest);
          return ListView(
            padding: EdgeInsets.all(14 * scale),
            children: [
              Container(
                padding: EdgeInsets.all(16 * scale),
                decoration: BoxDecoration(
                  color: GameColors.paper,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: GameColors.wood, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.appTitle,
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 22 * scale,
                        fontWeight: FontWeight.w900,
                        color: GameColors.primary,
                      ),
                    ),
                    SizedBox(height: 2 * scale),
                    Text(
                      updated,
                      style: TextStyle(
                        fontSize: 12 * scale,
                        color: GameColors.dim,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 12 * scale),
                    for (final sec in sections) ...[
                      Text(
                        sec.$1,
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 16 * scale,
                          fontWeight: FontWeight.w800,
                          color: GameColors.primary,
                        ),
                      ),
                      SizedBox(height: 4 * scale),
                      Text(
                        sec.$2,
                        style: TextStyle(
                          fontSize: 14 * scale,
                          height: 1.45,
                          color: GameColors.ink,
                        ),
                      ),
                      SizedBox(height: 12 * scale),
                    ],
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  static const List<(String, String)> _sectionsVi = [
    (
      '1. Dữ liệu lưu trên thiết bị',
      'Tiến trình chơi (xu, cấp mở khoá, huy hiệu, kỷ lục, chuỗi ngày, câu hay sai) '
          'và tuỳ chọn ngôn ngữ/âm thanh được lưu cục bộ ngay trên thiết bị của bạn '
          'bằng SharedPreferences. Ứng dụng không yêu cầu tạo tài khoản và không thu '
          'thập tên, email, số điện thoại hay vị trí chính xác.',
    ),
    (
      '2. Phân tích & Báo lỗi (Firebase)',
      'Ứng dụng sử dụng Google Firebase Analytics để đo các sự kiện sử dụng ẩn danh '
          '(như hoàn thành hướng dẫn, bắt đầu/kết thúc ca chơi, chọn chế độ, mở khoá tier) '
          'và Firebase Crashlytics để ghi nhận báo cáo sự cố kỹ thuật giúp cải thiện độ ổn định. '
          'Dữ liệu được xử lý theo Chính sách bảo mật của Google.',
    ),
    (
      '3. Thông báo nhắc mở quán',
      'Nếu bạn bật thông báo, ứng dụng chỉ lên lịch nhắc cục bộ trên thiết bị '
          'và không gửi dữ liệu ra máy chủ ngoài. Bạn có thể tắt bất kỳ lúc nào trong Cài đặt.',
    ),
    (
      '4. Chia sẻ kết quả',
      'Khi bạn bấm chia sẻ, ứng dụng tạo ảnh kết quả tạm thời trên máy và mở '
          'hộp thoại chia sẻ của hệ điều hành. Bạn toàn quyền chọn nơi chia sẻ.',
    ),
    (
      '5. Quyền kiểm soát của bạn',
      'Bạn có thể xoá toàn bộ tiến trình chơi cục bộ bất kỳ lúc nào bằng mục '
          '"Đặt lại tiến trình chơi" trong Cài đặt, hoặc gỡ cài đặt ứng dụng.',
    ),
    (
      '6. Thay đổi chính sách & Liên hệ',
      'Chính sách này có thể được cập nhật khi ứng dụng bổ sung tính năng mới '
          '(ví dụ quảng cáo hoặc gói mua trong ứng dụng). Phiên bản mới nhất luôn được '
          'cập nhật trên trang ứng dụng trên Google Play / App Store.',
    ),
  ];

  static const List<(String, String)> _sectionsEn = [
    (
      '1. Data stored on your device',
      'Your game progress (coins, unlocked items, badges, high scores, streak, '
          'review history) and language/audio preferences are stored locally on your '
          'device using SharedPreferences. The app does not require an account and '
          'does not collect your name, email, phone number, or precise location.',
    ),
    (
      '2. Analytics & Crash Reporting (Firebase)',
      'The app uses Google Firebase Analytics to measure anonymous usage events '
          '(such as tutorial completion, shift start/end, mode selection, tier unlocks) '
          'and Firebase Crashlytics to collect crash reports that help improve stability. '
          'Data is processed under Google’s Privacy Policy.',
    ),
    (
      '3. Local Reminder Notifications',
      'If enabled, reminder notifications are scheduled locally on your device '
          'without sending data to an external server. You can turn them off anytime in Settings.',
    ),
    (
      '4. Sharing Results',
      'When you choose to share a result, the app generates a temporary share card '
          'image locally and opens your device’s native share sheet. You control where it is shared.',
    ),
    (
      '5. Your Choices',
      'You can erase all local game progress anytime using "Reset progress" in '
          'Settings, or by uninstalling the app.',
    ),
    (
      '6. Changes & Contact',
      'This policy may be updated when new features are added (such as ads or '
          'in-app purchases). The latest version will always be linked from the '
          'app’s Google Play / App Store listing.',
    ),
  ];
}
