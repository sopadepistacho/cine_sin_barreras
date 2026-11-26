import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/color_modes.dart';

class PreferencesService extends ChangeNotifier {
  PreferencesService._();
  static final PreferencesService instance = PreferencesService._();

  static const _kColorMode = 'color_mode';

  ColorModeType _colorMode = ColorModeType.estandar;
  ColorModeType get colorMode => _colorMode;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_kColorMode);
    if (stored != null) {
      _colorMode = ColorModeType.values.firstWhere(
        (e) => e.name == stored,
        orElse: () => ColorModeType.estandar,
      );
    }
  }

  Future<void> setColorMode(ColorModeType mode) async {
    _colorMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kColorMode, mode.name);
    notifyListeners();
  }
}