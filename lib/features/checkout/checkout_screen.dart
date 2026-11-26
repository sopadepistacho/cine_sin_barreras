import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/accessible_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _secondsLeft = 60;
  bool _paused = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_paused) return;
      if (_secondsLeft <= 1) {
        t.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen y Confirmación')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Temporizador (RF-06)
              Semantics(
                liveRegion: true,
                label: 'Tiempo restante de reserva: $_secondsLeft segundos. '
                    '${_paused ? "En pausa" : "En curso"}',
                child: Card(
                  color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.timer),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Tiempo restante: $_secondsLeft s${_paused ? " (en pausa)" : ""}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          tooltip: _paused ? 'Reanudar' : 'Pausar',
                          onPressed: () => setState(() => _paused = !_paused),
                          icon: Icon(_paused ? Icons.play_arrow : Icons.pause),
                        ),
                        IconButton(
                          tooltip: 'Ampliar 30 segundos',
                          onPressed: () => setState(() => _secondsLeft += 30),
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const _SummaryCard(
                title: 'Película #1',
                lines: ['2D · Subtitulada (español)', 'Asientos: F1-4, F1-5'],
              ),
              const SizedBox(height: 12),
              const _SummaryCard(
                title: 'Película #2',
                lines: ['3D · Sin subtítulos', 'Asientos: F2-3'],
              ),
              const SizedBox(height: 16),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('TOTAL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text('\$120.00', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
              const SizedBox(height: 24),
              AccessibleButton(
                label: 'PAGAR',
                icon: Icons.credit_card,
                onPressed: _secondsLeft == 0
                    ? null
                    : () => context.push('/confirmacion'),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Volver'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final List<String> lines;
  const _SummaryCard({required this.title, required this.lines});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 6),
            ...lines.map((l) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(l),
                )),
          ],
        ),
      ),
    );
  }
}