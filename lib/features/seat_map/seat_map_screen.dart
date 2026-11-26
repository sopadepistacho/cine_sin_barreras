import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/services/preferences_service.dart';
import '../../core/theme/color_modes.dart';
import '../../core/widgets/accessible_button.dart';
import '../../data/models/seat.dart';
import '../../data/repositories/seats_repository.dart';

class SeatMapScreen extends StatefulWidget {
  const SeatMapScreen({super.key});

  @override
  State<SeatMapScreen> createState() => _SeatMapScreenState();
}

class _SeatMapScreenState extends State<SeatMapScreen> {
  final _repo = SeatsRepository();
  late List<Seat> _seats;
  double _scale = 1.0;

  @override
  void initState() {
    super.initState();
    _seats = _repo.generateSeats();
  }

  void _toggleSeat(Seat s) {
    if (s.status == SeatStatus.ocupada) return;
    setState(() {
      s.status = s.status == SeatStatus.seleccionada
          ? SeatStatus.libre
          : SeatStatus.seleccionada;
    });
  }

  IconData _iconFor(Seat s) {
    if (s.type == SeatType.pmr) return Icons.accessible;
    switch (s.status) {
      case SeatStatus.libre:
        return Icons.event_seat_outlined;
      case SeatStatus.ocupada:
        return Icons.block;
      case SeatStatus.seleccionada:
        return Icons.check_circle;
    }
  }

  Color _colorFor(Seat s, Palette p) {
    if (s.type == SeatType.pmr) return p.accessible;
    switch (s.status) {
      case SeatStatus.libre:
        return p.free;
      case SeatStatus.ocupada:
        return p.occupied;
      case SeatStatus.seleccionada:
        return p.selected;
    }
  }

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PreferencesService>();
    final palette = ColorModes.paletteFor(prefs.colorMode);
    final rows = _seats.map((s) => s.row).toSet().toList()..sort();
    final selected = _seats.where((s) => s.status == SeatStatus.seleccionada).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa de Asientos'),
        actions: [
          IconButton(
            tooltip: 'Ajustes de accesibilidad',
            icon: const Icon(Icons.accessibility_new),
            onPressed: () => context.push('/ajustes'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Leyenda textual (RNF-A03)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _LegendItem(icon: Icons.event_seat_outlined, label: 'Libre'),
                  _LegendItem(icon: Icons.block, label: 'Ocupada'),
                  _LegendItem(icon: Icons.check_circle, label: 'Seleccionada'),
                  _LegendItem(icon: Icons.accessible, label: 'PMR'),
                ],
              ),
            ),
            // Controles de zoom (RNF-A07)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filledTonal(
                  onPressed: () => setState(() => _scale = (_scale - 0.1).clamp(0.6, 1.6)),
                  icon: const Icon(Icons.remove),
                  tooltip: 'Alejar',
                ),
                const SizedBox(width: 12),
                Text('${(_scale * 100).round()}%'),
                const SizedBox(width: 12),
                IconButton.filledTonal(
                  onPressed: () => setState(() => _scale = (_scale + 0.1).clamp(0.6, 1.6)),
                  icon: const Icon(Icons.add),
                  tooltip: 'Acercar',
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Transform.scale(
                  scale: _scale,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        for (final r in rows)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: _seats
                                    .where((s) => s.row == r)
                                    .map((s) => Padding(
                                          padding: const EdgeInsets.all(4),
                                          child: Semantics(
                                            button: true,
                                            selected: s.status == SeatStatus.seleccionada,
                                            label: s.label,
                                            child: InkWell(
                                              onTap: s.status == SeatStatus.ocupada
                                                  ? null
                                                  : () => _toggleSeat(s),
                                              child: Container(
                                                width: 52,
                                                height: 52,
                                                decoration: BoxDecoration(
                                                  color: _colorFor(s, palette),
                                                  borderRadius: BorderRadius.circular(10),
                                                  border: Border.all(
                                                    color: s.status == SeatStatus.seleccionada
                                                        ? Colors.black
                                                        : Colors.transparent,
                                                    width: 2,
                                                  ),
                                                ),
                                                child: Icon(_iconFor(s),
                                                    color: Colors.white, size: 24),
                                              ),
                                            ),
                                          ),
                                        ))
                                    .toList(),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: AccessibleButton(
                label: 'CONTINUAR (${selected.length} asientos)',
                icon: Icons.arrow_forward,
                onPressed: selected.isEmpty
                    ? null
                    : () => context.push('/checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _LegendItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 4),
        Text(label),
      ],
    );
  }
}