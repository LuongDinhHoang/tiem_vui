import '../l10n/strings.dart';

/// Chế độ chơi.
enum GameMode {
  /// Ca thường: 5 khách, 30 giây/khách.
  shift,

  /// Chơi nhanh: 60 giây tổng, trả lời càng nhiều càng tốt.
  blitz,

  /// Vô tận: 3 mạng, sai/hết giờ mất 1 mạng.
  endless,

  /// Ôn câu sai: luyện lại các câu đã trả lời nhầm, không áp lực thời gian.
  review,

  /// Thử thách hàng ngày: 5 câu cố định theo ngày, chia sẻ kiểu Wordle.
  daily,
}

extension GameModeLabel on GameMode {
  String get label => switch (this) {
        GameMode.shift => s.modeShift,
        GameMode.blitz => s.modeBlitz,
        GameMode.endless => s.modeEndless,
        GameMode.review => s.modeReview,
        GameMode.daily => 'Thử thách ngày',
      };
}
