import 'package:flutter/material.dart';
import 'app.dart';
import 'core/services/preferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesService.instance.init();
  runApp(const CineSinBarrerasApp());
}