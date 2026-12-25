import 'package:flutter/material.dart';

// Bảng màu cổ điển Việt Nam thời 9x-2000: giấy ố, đỏ gạch, xanh rêu,
// vàng nghệ, gỗ nâu — gợi bao bì và biển hiệu tạp hóa xưa.
class GameColors {
  static const cream = Color(0xFFF2E6C8);
  static const paper = Color(0xFFF8F0DA);
  static const wood = Color(0xFFA9763F);
  static const woodDark = Color(0xFF6E4423);
  static const primary = Color(0xFF1E5B4F);
  static const brick = Color(0xFFB23A2A);
  static const sky = Color(0xFF6E9E96);
  static const orange = Color(0xFFC97A2E);
  static const yellow = Color(0xFFD99A2B);
  static const green = Color(0xFF4F7942);
  static const greenSoft = Color(0xFFE4EBD3);
  static const red = Color(0xFFB23A2A);
  static const redSoft = Color(0xFFF2DCD3);
  static const ink = Color(0xFF3B3025);
  static const dim = Color(0xFF8B7A60);

  static const pastels = [
    Color(0xFFF6E7C1),
    Color(0xFFCFE3D6),
    Color(0xFFF3D9C6),
    Color(0xFFDCE4EE),
    Color(0xFFEFD6D8),
    Color(0xFFE8E3C4),
  ];

  static Color pastelFor(String id) => pastels[id.hashCode % pastels.length];
}

class GameTheme {
  static ThemeData get data {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: GameColors.cream,
      colorScheme: base.colorScheme.copyWith(
        primary: GameColors.primary,
        secondary: GameColors.brick,
        error: GameColors.red,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: GameColors.brick,
          foregroundColor: GameColors.paper,
          textStyle: const TextStyle(
              fontWeight: FontWeight.w800, letterSpacing: 1.2),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: GameColors.primary,
          side: const BorderSide(color: GameColors.woodDark, width: 2),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      textTheme: base.textTheme.apply(
        bodyColor: GameColors.ink,
        displayColor: GameColors.ink,
      ),
    );
  }
}

// Hệ số scale theo kích thước màn hình, chuẩn 402x874 (iPhone 17 Pro).
// Nhận Size trực tiếp từ LayoutBuilder — MediaQuery.sizeOf không tin được
// trong widget test (setSurfaceSize không cập nhật View).
double uiScaleFor(Size size) {
  final s = (size.width / 402 + size.height / 874) / 2;
  return s.clamp(0.85, 1.4);
}
