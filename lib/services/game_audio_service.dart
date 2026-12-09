import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class GameAudioService {
  GameAudioService._();

  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playDiceRoll() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('audio/dice_roll.wav'));
    } on Exception catch (error, stackTrace) {
      debugPrint('No se pudo reproducir el sonido de dados: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
