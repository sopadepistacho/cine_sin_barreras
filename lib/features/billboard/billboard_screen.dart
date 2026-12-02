import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/accessible_chip.dart';
import '../../data/repositories/movies_repository.dart';

class BillboardScreen extends StatefulWidget {
  const BillboardScreen({super.key});

  @override
  State<BillboardScreen> createState() => _BillboardScreenState();
}

class _BillboardScreenState extends State<BillboardScreen> {
  final _repo = MoviesRepository();

  final Set<String> _activeFilters = <String>{};

  bool get _hasFilters => _activeFilters.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final allMovies = _repo.getMovies();

    final movies = allMovies.where((m) {
      final sessions = _repo.getSessionsFor(m.id);
      final hasSubs = sessions.any((s) => s.subtitled);
      final hasAD = sessions.any((s) => s.audioDescription);
      final hasLoop = sessions.any((s) => s.magneticLoop);
      final has3D = sessions.any((s) => s.format == '3D');
      final hasGlasses = sessions.any((s) => s.glassesProvided);

      if (_activeFilters.contains('cc') && !hasSubs) return false;
      if (_activeFilters.contains('ad') && !hasAD) return false;
      if (_activeFilters.contains('loop') && !hasLoop) return false;
      if (_activeFilters.contains('3d') && !has3D) return false;
      if (_activeFilters.contains('glasses') && !hasGlasses) return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cartelera'),
        actions: [
          IconButton(
            tooltip: 'Ajustes de accesibilidad',
            icon: const Icon(Icons.accessibility_new),
            onPressed: () => context.push('/ajustes'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Semantics(
                    label: 'Buscar película',
                    textField: true,
                    child: const TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Buscar...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Semantics(
                  label: _hasFilters
                      ? 'Filtros activos: ${_activeFilters.length}'
                      : 'Abrir filtros de accesibilidad',
                  button: true,
                  child: Badge(
                    isLabelVisible: _hasFilters,
                    label: Text('${_activeFilters.length}'),
                    child: IconButton.filledTonal(
                      icon: const Icon(Icons.filter_alt),
                      tooltip: 'Filtrar por accesibilidad',
                      onPressed: () => _openFiltersSheet(context),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_hasFilters)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._activeFilters.map((key) => AccessibleChip(
                        icon: _iconForFilter(key),
                        label: _labelForFilter(key),
                      )),
                  TextButton.icon(
                    onPressed: () =>
                        setState(() => _activeFilters.clear()),
                    icon: const Icon(Icons.clear, size: 18),
                    label: const Text('Limpiar'),
                  ),
                ],
              ),
            ),
          Expanded(
            child: movies.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'No hay películas que cumplan los filtros seleccionados.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.55,
                    ),
                    itemCount: movies.length,
                    itemBuilder: (context, i) {
                      final m = movies[i];
                      final sessions = _repo.getSessionsFor(m.id);
                      final hasSubs = sessions.any((s) => s.subtitled);
                      final hasAD =
                          sessions.any((s) => s.audioDescription);
                      final hasLoop =
                          sessions.any((s) => s.magneticLoop);
                      final has3D =
                          sessions.any((s) => s.format == '3D');
                      final hasGlasses =
                          sessions.any((s) => s.glassesProvided);

                      return Semantics(
                        label: '${m.title}'
                            '${hasSubs ? ", con subtítulos" : ""}'
                            '${hasAD ? ", con audiodescripción" : ""}'
                            '${hasLoop ? ", con bucle magnético" : ""}'
                            '${has3D ? ", en 3D" : ""}',
                        button: true,
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () =>
                                context.push('/sesion/${m.id}'),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Container(
                                    color: Colors.grey.shade300,
                                    alignment: Alignment.center,
                                    child:
                                        const Icon(Icons.movie, size: 48),
                                  ),
                                ),
                                Expanded(
                                  flex: 5,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            m.title,
                                            maxLines: 2,
                                            overflow:
                                                TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontWeight:
                                                    FontWeight.bold),
                                          ),
                                          const SizedBox(height: 4),
                                          Wrap(
                                            spacing: 4,
                                            runSpacing: 4,
                                            children: [
                                              if (hasSubs)
                                                const AccessibleChip(
                                                  icon: Icons.closed_caption,
                                                  label: 'CC',
                                                ),
                                              if (hasAD)
                                                const AccessibleChip(
                                                  icon: Icons.hearing,
                                                  label: 'AD',
                                                ),
                                              if (hasLoop)
                                                const AccessibleChip(
                                                  icon: Icons
                                                      .settings_input_antenna,
                                                  label: 'Bucle',
                                                ),
                                              if (has3D)
                                                const AccessibleChip(
                                                  icon: Icons.threed_rotation,
                                                  label: '3D',
                                                ),
                                              if (hasGlasses)
                                                const AccessibleChip(
                                                  icon: Icons.visibility,
                                                  label: 'Gafas',
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _openFiltersSheet(BuildContext context) async {
    final tempFilters = Set<String>.from(_activeFilters);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'FILTROS DE ACCESIBILIDAD',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Marca los filtros que necesites. Se aplicarán todos a la vez.',
                    ),
                    const SizedBox(height: 12),
                    _filterCheckbox(
                      title: 'Subtítulos (CC)',
                      subtitle: 'Sesiones con subtitulado disponible',
                      value: tempFilters.contains('cc'),
                      onChanged: (v) => setSheetState(() {
                        (v ?? false)
                            ? tempFilters.add('cc')
                            : tempFilters.remove('cc');
                      }),
                    ),
                    _filterCheckbox(
                      title: 'Audiodescripción (AD)',
                      subtitle: 'Sesiones con audiodescripción',
                      value: tempFilters.contains('ad'),
                      onChanged: (v) => setSheetState(() {
                        (v ?? false)
                            ? tempFilters.add('ad')
                            : tempFilters.remove('ad');
                      }),
                    ),
                    _filterCheckbox(
                      title: 'Bucle magnético',
                      subtitle: 'Sesiones con bucle magnético',
                      value: tempFilters.contains('loop'),
                      onChanged: (v) => setSheetState(() {
                        (v ?? false)
                            ? tempFilters.add('loop')
                            : tempFilters.remove('loop');
                      }),
                    ),
                    _filterCheckbox(
                      title: 'Formato 3D',
                      subtitle: 'Sesiones en 3D',
                      value: tempFilters.contains('3d'),
                      onChanged: (v) => setSheetState(() {
                        (v ?? false)
                            ? tempFilters.add('3d')
                            : tempFilters.remove('3d');
                      }),
                    ),
                    _filterCheckbox(
                      title: 'Gafas en taquilla',
                      subtitle: 'Sesiones con gafas disponibles',
                      value: tempFilters.contains('glasses'),
                      onChanged: (v) => setSheetState(() {
                        (v ?? false)
                            ? tempFilters.add('glasses')
                            : tempFilters.remove('glasses');
                      }),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setSheetState(tempFilters.clear);
                            },
                            child: const Text('Limpiar'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _activeFilters
                                  ..clear()
                                  ..addAll(tempFilters);
                              });
                              Navigator.of(sheetContext).pop();
                            },
                            child: const Text('Aplicar'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _filterCheckbox({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return CheckboxListTile(
      value: value,
      onChanged: onChanged,
      title: Text(title),
      subtitle: Text(subtitle),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }

  IconData _iconForFilter(String key) {
    switch (key) {
      case 'cc':
        return Icons.closed_caption;
      case 'ad':
        return Icons.hearing;
      case 'loop':
        return Icons.settings_input_antenna;
      case '3d':
        return Icons.threed_rotation;
      case 'glasses':
        return Icons.visibility;
      default:
        return Icons.filter_alt;
    }
  }

  String _labelForFilter(String key) {
    switch (key) {
      case 'cc':
        return 'CC';
      case 'ad':
        return 'AD';
      case 'loop':
        return 'Bucle';
      case '3d':
        return '3D';
      case 'glasses':
        return 'Gafas';
      default:
        return key;
    }
  }
}