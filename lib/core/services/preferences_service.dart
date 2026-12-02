import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/color_modes.dart';

class PreferencesService extends ChangeNotifier {
  PreferencesService._();
  static final PreferencesService instance = PreferencesService._();

  static const _kColorMode = 'color_mode';
  static const _kVibrationEnabled = 'vibration_enabled';
  static const _kSubtitlesEnabled = 'subtitles_enabled';
  static const _kFontScale = 'font_scale';

  ColorModeType _colorMode = ColorModeType.estandar;
  ColorModeType get colorMode => _colorMode;

  bool _vibrationEnabled = true;
  bool get vibrationEnabled => _vibrationEnabled;

  bool _subtitlesEnabled = true;
  bool get subtitlesEnabled => _subtitlesEnabled;

  double _fontScale = 1.0;
  double get fontScale => _fontScale;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_kColorMode);
    if (stored != null) {
      _colorMode = ColorModeType.values.firstWhere(
        (e) => e.name == stored,
        orElse: () => ColorModeType.estandar,
      );
    }
    _vibrationEnabled = prefs.getBool(_kVibrationEnabled) ?? true;
    _subtitlesEnabled = prefs.getBool(_kSubtitlesEnabled) ?? true;
    _fontScale = prefs.getDouble(_kFontScale) ?? 1.0;
  }

  Future<void> setColorMode(ColorModeType mode) async {
    _colorMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kColorMode, mode.name);
    notifyListeners();
  }

  Future<void> setVibrationEnabled(bool enabled) async {
    _vibrationEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kVibrationEnabled, enabled);
    notifyListeners();
  }

  Future<void> setSubtitlesEnabled(bool enabled) async {
    _subtitlesEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kSubtitlesEnabled, enabled);
    notifyListeners();
  }

  Future<void> setFontScale(double value) async {
    _fontScale = value < 1.0 ? 1.0 : value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_kFontScale, _fontScale);
    notifyListeners();
  }
}