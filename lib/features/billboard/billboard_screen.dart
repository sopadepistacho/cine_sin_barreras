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
  bool _onlySubtitled = false;

  @override
  Widget build(BuildContext context) {
    final movies = _onlySubtitled
        ? _repo.getMoviesWithSubtitles()
        : _repo.getMovies();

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
                  label: _onlySubtitled
                      ? 'Filtro de subtitulado activo'
                      : 'Filtro de subtitulado inactivo',
                  button: true,
                  child: IconButton.filledTonal(
                    icon: const Icon(Icons.filter_alt),
                    tooltip: 'Filtrar por subtitulado',
                    onPressed: () =>
                        setState(() => _onlySubtitled = !_onlySubtitled),
                  ),
                ),
              ],
            ),
          ),
          if (_onlySubtitled)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: AccessibleChip(
                icon: Icons.closed_caption,
                label: 'Solo sesiones con subtítulos',
              ),
            ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
                final hasAD = sessions.any((s) => s.audioDescription);
                final hasLoop = sessions.any((s) => s.magneticLoop);
                final has3D = sessions.any((s) => s.format == '3D');
                final hasGlasses = sessions.any((s) => s.glassesProvided);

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
                      onTap: () => context.push('/sesion/${m.id}'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 4,
                            child: Container(
                              color: Colors.grey.shade300,
                              alignment: Alignment.center,
                              child: const Icon(Icons.movie, size: 48),
                            ),
                          ),
                          Expanded(
                            flex: 5,
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      m.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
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
                                            icon: Icons.settings_input_antenna,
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
}