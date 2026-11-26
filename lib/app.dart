import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/services/preferences_service.dart';
import 'routes/app_router.dart';

class CineSinBarrerasApp extends StatelessWidget {
  const CineSinBarrerasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<PreferencesService>(
      create: (_) => PreferencesService.instance,
      child: Consumer<PreferencesService>(
        builder: (context, prefs, _) {
          return MaterialApp.router(
            title: 'CineSinBarreras',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.base(prefs.colorMode),
            routerConfig: appRouter,
            builder: (context, child) {
              // RNF-A05: escalado de texto global hasta 200%
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(prefs.fontScale),
                ),
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}