import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _player = AudioPlayer();

  Future<void> playDone({bool enabled = true}) async {
    if (!enabled) return;
    try {
      HapticFeedback.mediumImpact();
      await _player.stop();
      await _player.play(AssetSource('sounds/done.mp3'));
    } catch (_) {}
  }

  Future<void> playDayComplete({bool enabled = true}) async {
    if (!enabled) return;
    try {
      HapticFeedback.heavyImpact();
      await _player.stop();
      await _player.play(AssetSource('sounds/day_complete.mp3'));
    } catch (_) {}
  }
}
