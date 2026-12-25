/// Chế độ chơi.
enum GameMode {
  /// Ca thường: 5 khách, 30 giây/khách.
  shift,

  /// Chơi nhanh: 60 giây tổng, trả lời càng nhiều càng tốt.
  blitz,

  /// Vô tận: 3 mạng, sai/hết giờ mất 1 mạng.
  endless,
}

extension GameModeLabel on GameMode {
  String get label => switch (this) {
        GameMode.shift => 'Ca thường',
        GameMode.blitz => 'Chơi nhanh 60s',
        GameMode.endless => 'Vô tận',
      };
}
