import 'package:flutter/foundation.dart';
import 'package:vibration/vibration.dart';
import 'preferences_service.dart';

class HapticsService {
  static Future<void> success() async {
    if (!PreferencesService.instance.vibrationEnabled) return;
    if (kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      return;
    }
    try {
      if (await Vibration.hasVibrator() == true) {
        Vibration.vibrate(pattern: [0, 200, 100, 200]);
      }
    } catch (_) {}
  }
}