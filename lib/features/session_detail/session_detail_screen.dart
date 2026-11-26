import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/accessible_button.dart';
import '../../core/widgets/accessible_chip.dart';
import '../../data/repositories/movies_repository.dart';

class SessionDetailScreen extends StatelessWidget {
  final String movieId;
  const SessionDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    final repo = MoviesRepository();
    final movie = repo.getMovies().firstWhere((m) => m.id == movieId);
    final sessions = repo.getSessionsFor(movieId);

    return Scaffold(
      appBar: AppBar(title: const Text('Ficha de Sesión y Sala')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Póster de la película (solo en la ficha de sesión)
              Container(
                height: 180,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(
                  movie.posterAsset,
                  fit: BoxFit.cover,
                  semanticLabel: 'Póster de ${movie.title}',
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: const Icon(Icons.movie, size: 48),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('PELÍCULA', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 4),
              Text(movie.title, style: Theme.of(context).textTheme.titleLarge),
              const Divider(height: 32),
              ...sessions.map((s) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(s.time,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(width: 12),
                              if (s.subtitled)
                                AccessibleChip(
                                  icon: Icons.closed_caption,
                                  label:
                                      'Subtitulada (${s.subtitleLanguage})',
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              AccessibleChip(
                                icon: Icons.videocam,
                                label: 'Formato ${s.format}',
                              ),
                              if (s.glassesProvided)
                                const AccessibleChip(
                                  icon: Icons.visibility,
                                  label: 'Gafas en taquilla',
                                ),
                              if (s.audioDescription)
                                const AccessibleChip(
                                  icon: Icons.hearing,
                                  label: 'Audiodescripción',
                                ),
                              if (s.magneticLoop)
                                const AccessibleChip(
                                  icon: Icons.settings_input_antenna,
                                  label: 'Bucle magnético',
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Semantics(
                            label:
                                'Sesión ${s.time}, ${s.subtitled ? "con subtítulos en ${s.subtitleLanguage}" : "sin subtítulos"}, formato ${s.format}${s.glassesProvided ? ", se ofrecen gafas en taquilla" : ""}',
                            child: AccessibleButton(
                              label: 'ASIENTOS',
                              icon: Icons.event_seat,
                              onPressed: () => context.push('/asientos'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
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