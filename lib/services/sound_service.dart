import 'dart:async';

import 'package:audioplayers/audioplayers.dart';

enum SoundEffect { correct, wrong, open }

class SoundService {
  static const _bgAsset = 'sounds/bg_flute.m4a';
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
  static bool _appInBackground = false;
  static bool _bgPausedByLifecycle = false;
  static Duration? _bgPausedPosition;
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
    _bgPausedByLifecycle = false;
    _bgPausedPosition = null;
    _bgCompleteSub ??= _bg.onPlayerComplete.listen((_) async {
      if (!_bgPlaying || _appInBackground || _bgPausedByLifecycle) return;
      try {
        await _bg.setVolume(_bgVolume);
        await _bg.play(AssetSource(_bgAsset));
      } catch (_) {
        // thiết bị câm / không có audio — bỏ qua
      }
    });
    if (_appInBackground) {
      _bgPausedByLifecycle = true;
      return;
    }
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
    _bgPausedByLifecycle = false;
    _bgPausedPosition = null;
    try {
      await _bg.stop();
    } catch (_) {}
  }

  /// Tạm dừng âm thanh khi ứng dụng xuống nền (pause/hidden).
  static Future<void> pauseForLifecycle() async {
    if (_appInBackground) return;
    _appInBackground = true;
    try {
      await _player.stop();
    } catch (_) {}
    if (!_appInBackground || !_bgPlaying || _bgPausedByLifecycle) return;
    _bgPausedByLifecycle = true;
    try {
      _bgPausedPosition = await _bg.getCurrentPosition();
    } catch (_) {}
    if (!_appInBackground || !_bgPlaying) return;
    try {
      await _bg.pause();
    } catch (_) {}
  }

  /// Phát tiếp nhạc nền khi ứng dụng quay lại tiền cảnh (resume).
  static Future<void> resumeFromLifecycle() async {
    _appInBackground = false;
    if (!_bgPlaying) {
      await startBackground();
      return;
    }
    if (!_bgPausedByLifecycle && _bg.state == PlayerState.playing) return;
    _bgPausedByLifecycle = false;
    try {
      if (_bg.state == PlayerState.paused) {
        await _bg.resume();
      }
      if (!_appInBackground && _bgPlaying && _bg.state != PlayerState.playing) {
        await _bg.setAudioContext(_bgContext);
        await _bg.setReleaseMode(ReleaseMode.loop);
        await _bg.setVolume(_bgVolume);
        await _bg.play(AssetSource(_bgAsset), position: _bgPausedPosition);
      }
    } catch (_) {
      if (_appInBackground || !_bgPlaying) return;
      try {
        await _bg.setAudioContext(_bgContext);
        await _bg.setReleaseMode(ReleaseMode.loop);
        await _bg.setVolume(_bgVolume);
        await _bg.play(AssetSource(_bgAsset), position: _bgPausedPosition);
      } catch (_) {}
    }
  }

  static Future<void> applySoundEnabled(bool enabled) =>
      enabled ? startBackground() : stopBackground();
}
