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
            const Text('MODO DE COLOR ACCESIBLE',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            const Text(
              'Adapta la paleta de la interfaz a tu tipo de daltonismo. '
              'La preferencia se guarda automáticamente.',
            ),
            const SizedBox(height: 12),
            ...ColorModeType.values.map(
              (mode) => Semantics(
                selected: prefs.colorMode == mode,
                label: 'Modo ${mode.name}',
                child: RadioListTile<ColorModeType>(
                  title: Text(_label(mode)),
                  value: mode,
                  groupValue: prefs.colorMode,
                  onChanged: (v) => prefs.setColorMode(v!),
                ),
              ),
            ),
            const Divider(height: 32),
            const ListTile(
              leading: Icon(Icons.closed_caption),
              title: Text('Subtítulos en tráilers'),
              subtitle: Text('Activado por defecto'),
            ),
            const ListTile(
              leading: Icon(Icons.vibration),
              title: Text('Vibración en confirmaciones'),
              subtitle: Text('Activado por defecto'),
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