import 'package:flutter/material.dart';

enum ColorModeType { estandar, deuteranopia, protanopia, tritanopia }

class Palette {
  final Color primary;
  final Color secondary;
  final Color error;
  final Color free;
  final Color occupied;
  final Color selected;
  final Color accessible;
  const Palette({
    required this.primary,
    required this.secondary,
    required this.error,
    required this.free,
    required this.occupied,
    required this.selected,
    required this.accessible,
  });
}

class ColorModes {
  static Palette paletteFor(ColorModeType mode) {
    switch (mode) {
      case ColorModeType.deuteranopia:
        return const Palette(
          primary: Color(0xFF0057B8),      // azul
          secondary: Color(0xFFF0A500),    // ámbar
          error: Color(0xFF7A0099),        // morado
          free: Color(0xFF8FB8E8),
          occupied: Color(0xFF3A3A3A),
          selected: Color(0xFF0057B8),
          accessible: Color(0xFFF0A500),
        );
      case ColorModeType.protanopia:
        return const Palette(
          primary: Color(0xFF003F8F),
          secondary: Color(0xFF00A0B0),    // cian
          error: Color(0xFF8A2BE2),
          free: Color(0xFFA9D6E5),
          occupied: Color(0xFF2E2E2E),
          selected: Color(0xFF003F8F),
          accessible: Color(0xFF00A0B0),
        );
      case ColorModeType.tritanopia:
        return const Palette(
          primary: Color(0xFFB0006D),      // magenta
          secondary: Color(0xFF7A5C00),
          error: Color(0xFFB0006D),
          free: Color(0xFFE8C7DE),
          occupied: Color(0xFF2E2E2E),
          selected: Color(0xFFB0006D),
          accessible: Color(0xFF7A5C00),
        );
      case ColorModeType.estandar:
      default:
        return const Palette(
          primary: Color(0xFF0D47A1),
          secondary: Color(0xFF00695C),
          error: Color(0xFFB00020),
          free: Color(0xFFC8E6C9),
          occupied: Color(0xFF9E9E9E),
          selected: Color(0xFF0D47A1),
          accessible: Color(0xFFF57C00),
        );
    }
  }
}