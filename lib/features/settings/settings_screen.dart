import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/preferences_service.dart';
import '../../core/theme/color_modes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PreferencesService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes de Accesibilidad')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'MODO DE COLOR ACCESIBLE',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'Adapta la paleta de la interfaz a tu tipo de daltonismo. '
              'La preferencia se guarda automáticamente.',
            ),
            const SizedBox(height: 12),
            ...ColorModeType.values.map(
              (mode) => Semantics(
                selected: prefs.colorMode == mode,
                label: 'Modo ${_label(mode)}',
                child: RadioListTile<ColorModeType>(
                  title: Text(_label(mode)),
                  value: mode,
                  groupValue: prefs.colorMode,
                  onChanged: (v) => prefs.setColorMode(v!),
                ),
              ),
            ),
            const Divider(height: 32),

            // Switch de subtítulos (RF-03 + RNF-A08)
            Semantics(
              toggled: prefs.subtitlesEnabled,
              label: 'Subtítulos en tráilers',
              child: SwitchListTile(
                secondary: const Icon(Icons.closed_caption),
                title: const Text('Subtítulos en tráilers'),
                subtitle: Text(
                  prefs.subtitlesEnabled
                      ? 'Activados: los tráilers mostrarán subtítulos'
                      : 'Desactivados: los tráilers no mostrarán subtítulos',
                ),
                value: prefs.subtitlesEnabled,
                onChanged: (v) => prefs.setSubtitlesEnabled(v),
              ),
            ),

            // Switch de vibración (RNF-A06 + RNF-A08)
            Semantics(
              toggled: prefs.vibrationEnabled,
              label: 'Vibración en confirmaciones',
              child: SwitchListTile(
                secondary: const Icon(Icons.vibration),
                title: const Text('Vibración en confirmaciones'),
                subtitle: Text(
                  prefs.vibrationEnabled
                      ? 'Activada: la app vibrará al confirmar la compra'
                      : 'Desactivada: solo se mostrará la confirmación visual',
                ),
                value: prefs.vibrationEnabled,
                onChanged: (v) => prefs.setVibrationEnabled(v),
              ),
            ),

            const Divider(height: 32),

            // Tamaño de fuente (RNF-A05 + RNF-A08) — sin límite superior
            const Text(
              'TAMAÑO DE FUENTE',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ajusta el tamaño del texto de toda la app. '
              'No hay límite superior: amplía todo lo que necesites. '
              'La preferencia se guarda automáticamente.',
            ),
            const SizedBox(height: 8),
            Semantics(
              label:
                  'Tamaño de fuente al ${(prefs.fontScale * 100).round()} por ciento',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filledTonal(
                    tooltip: 'Reducir tamaño de fuente',
                    onPressed: prefs.fontScale <= 1.0
                        ? null
                        : () => prefs.setFontScale(prefs.fontScale - 0.1),
                    icon: const Icon(Icons.remove),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${(prefs.fontScale * 100).round()}%',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 12),
                  IconButton.filledTonal(
                    tooltip: 'Aumentar tamaño de fuente',
                    onPressed: () =>
                        prefs.setFontScale(prefs.fontScale + 0.1),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _label(ColorModeType mode) {
    switch (mode) {
      case ColorModeType.estandar:
        return 'Estándar';
      case ColorModeType.deuteranopia:
        return 'Deuteranopia (rojo-verde)';
      case ColorModeType.protanopia:
        return 'Protanopia (rojo-verde)';
      case ColorModeType.tritanopia:
        return 'Tritanopia (azul-amarillo)';
    }
  }
}