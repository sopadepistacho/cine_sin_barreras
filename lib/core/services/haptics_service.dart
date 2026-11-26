import 'package:vibration/vibration.dart';

class HapticsService {
  static Future<void> success() async {
    if (await Vibration.hasVibrator() == true) {
      Vibration.vibrate(pattern: [0, 200, 100, 200]);
    }
  }
}