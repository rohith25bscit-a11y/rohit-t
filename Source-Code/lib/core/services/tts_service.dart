import 'package:flutter_tts/flutter_tts.dart';

/// Text-to-Speech service supporting English (en-IN) and Tamil (ta-IN).
class TtsService {
  TtsService._();

  static final FlutterTts _tts = FlutterTts();

  static Future<void> speak(String text, {String languageCode = 'en'}) async {
    await _tts.stop();
    await _tts.setLanguage(languageCode == 'ta' ? 'ta-IN' : 'en-IN');
    await _tts.setSpeechRate(0.48);
    await _tts.speak(text);
  }

  static Future<void> stop() async {
    await _tts.stop();
  }
}
