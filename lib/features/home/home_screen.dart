import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/accessible_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bienvenida'),
        actions: [
          IconButton(
            tooltip: 'Ajustes de accesibilidad',
            icon: const Icon(Icons.accessibility_new),
            onPressed: () => context.push('/ajustes'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/Banner.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    semanticLabel: 'Imagen promocional de la cartelera',
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Películas destacadas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Película Destacada #1'),
              const SizedBox(height: 6),
              const Text('Película Destacada #2'),
              const SizedBox(height: 6),
              const Text('Película Destacada #3'),
              const SizedBox(height: 6),
              const Text('Película Destacada #4'),
              const SizedBox(height: 6),
              const Text('Película Destacada #5'),
              const SizedBox(height: 6),
              const Spacer(),
              const Card(
                child: ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text('León, Sonora'),
                  subtitle: Text('Cine accesible'),
                ),
              ),
              const SizedBox(height: 12),
              AccessibleButton(
                label: 'VER CARTELERA',
                icon: Icons.movie,
                onPressed: () => context.push('/cartelera'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}