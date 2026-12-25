import 'package:audioplayers/audioplayers.dart';

enum SoundEffect { correct, wrong, open }

class SoundService {
  static final AudioPlayer _player = AudioPlayer();
  static final AudioPlayer _bg = AudioPlayer();
  static bool _bgPlaying = false;

  static Future<void> play(SoundEffect effect) async {
    final asset = switch (effect) {
      SoundEffect.correct => 'sounds/correct.wav',
      SoundEffect.wrong => 'sounds/wrong.wav',
      SoundEffect.open => 'sounds/open.wav',
    };
    try {
      await _player.stop();
      await _player.play(AssetSource(asset));
    } catch (_) {
      // môi trường không có audio (test, thiết bị câm) — bỏ qua
    }
  }

  /// Nhạc nền sáo diều, lặp vòng, âm lượng nhỏ.
  static Future<void> startBackground() async {
    if (_bgPlaying) return;
    try {
      await _bg.setReleaseMode(ReleaseMode.loop);
      await _bg.setVolume(0.3);
      await _bg.play(AssetSource('sounds/bg_flute.wav'));
      _bgPlaying = true;
    } catch (_) {
      // thiết bị câm / không có audio — bỏ qua
    }
  }

  static Future<void> stopBackground() async {
    if (!_bgPlaying) return;
    try {
      await _bg.stop();
    } catch (_) {}
    _bgPlaying = false;
  }

  static Future<void> applySoundEnabled(bool enabled) =>
      enabled ? startBackground() : stopBackground();
}
