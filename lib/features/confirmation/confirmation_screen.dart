import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/services/haptics_service.dart';
import '../../core/widgets/accessible_button.dart';

class ConfirmationScreen extends StatefulWidget {
  const ConfirmationScreen({super.key});

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  @override
  void initState() {
    super.initState();
    HapticsService.success();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Bloquea el "atrás" para que no se vuelva al checkout tras pagar
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // Si el usuario intenta volver atrás, lo llevamos al inicio
        context.go('/');
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Confirmación'),
          automaticallyImplyLeading: false, // sin flecha de volver
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  liveRegion: true,
                  label:
                      'Compra completada. Recibirás la confirmación visual y por vibración.',
                  child: Column(
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 96,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        '¡Compra completada!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Tus entradas se han reservado correctamente.\n'
                        'Recibirás un correo con el resumen y las indicaciones de accesibilidad.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                AccessibleButton(
                  label: 'VOLVER AL INICIO',
                  icon: Icons.home,
                  onPressed: () => context.go('/'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}