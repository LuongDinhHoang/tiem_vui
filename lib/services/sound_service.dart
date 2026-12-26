import 'dart:async';

import 'package:audioplayers/audioplayers.dart';

enum SoundEffect { correct, wrong, open }

class SoundService {
  static const _bgAsset = 'sounds/bg_flute.mp3';
  static const _bgVolume = 0.3;

  // Nhạc nền giữ mặc định trên Android (AUDIOFOCUS_GAIN) để nhường khi có
  // cuộc gọi/ứng dụng khác, còn trên iOS cho phép trộn với âm thanh khác.
  static final AudioContext _bgContext = AudioContext(
    iOS: AudioContextIOS(
      category: AVAudioSessionCategory.playback,
      options: const {AVAudioSessionOptions.mixWithOthers},
    ),
  );

  // Hiệu ứng (đoán trúng/sai/mở) không xin audio focus để không ngắt nhạc nền.
  static final AudioContext _sfxContext = AudioContext(
    android: const AudioContextAndroid(
      contentType: AndroidContentType.sonification,
      usageType: AndroidUsageType.game,
      audioFocus: AndroidAudioFocus.none,
    ),
    iOS: AudioContextIOS(
      category: AVAudioSessionCategory.playback,
      options: const {AVAudioSessionOptions.mixWithOthers},
    ),
  );

  static final AudioPlayer _player = AudioPlayer();
  static final AudioPlayer _bg = AudioPlayer();
  static bool _bgPlaying = false;
  static Future<void>? _sfxReady;
  static StreamSubscription<void>? _bgCompleteSub;

  static Future<void> _ensureSfxConfigured() => _sfxReady ??= _configureSfx();

  static Future<void> _configureSfx() async {
    try {
      await _player.setAudioContext(_sfxContext);
    } catch (_) {
      _sfxReady = null;
      rethrow;
    }
  }

  static Future<void> play(SoundEffect effect) async {
    final asset = switch (effect) {
      SoundEffect.correct => 'sounds/correct.wav',
      SoundEffect.wrong => 'sounds/wrong.wav',
      SoundEffect.open => 'sounds/open.wav',
    };
    try {
      await _ensureSfxConfigured();
      await _player.stop();
      await _player.play(AssetSource(asset));
    } catch (_) {
      // môi trường không có audio (test, thiết bị câm) — bỏ qua
    }
  }

  /// Nhạc nền sáo diều, lặp vòng liên tục, âm lượng nhỏ.
  static Future<void> startBackground() async {
    if (_bgPlaying) return;
    _bgPlaying = true;
    _bgCompleteSub ??= _bg.onPlayerComplete.listen((_) async {
      if (!_bgPlaying) return;
      try {
        await _bg.setVolume(_bgVolume);
        await _bg.play(AssetSource(_bgAsset));
      } catch (_) {
        // thiết bị câm / không có audio — bỏ qua
      }
    });
    try {
      await _bg.setAudioContext(_bgContext);
      await _bg.setReleaseMode(ReleaseMode.loop);
      await _bg.setVolume(_bgVolume);
      await _bg.play(AssetSource(_bgAsset));
    } catch (_) {
      _bgPlaying = false;
    }
  }

  static Future<void> stopBackground() async {
    if (!_bgPlaying) return;
    _bgPlaying = false;
    try {
      await _bg.stop();
    } catch (_) {}
  }

  static Future<void> applySoundEnabled(bool enabled) =>
      enabled ? startBackground() : stopBackground();
}
