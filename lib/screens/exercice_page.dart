import 'package:flutter/material.dart';

class ExercicePage extends StatelessWidget {
  const ExercicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Exercice')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Squat', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: Icon(Icons.fitness_center),
              title: Text('Bas du corps'),
              subtitle: Text('3 séries de 12 répétitions'),
            ),
          ),
          const SizedBox(height: 24),
          Text('Consignes', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('1. Place tes pieds environ à la largeur des épaules.'),
          const SizedBox(height: 8),
          const Text('2. Plie les genoux et descends en reculant les hanches.'),
          const SizedBox(height: 8),
          const Text('3. Redresse-toi en poussant dans tes pieds.'),
        ],
      ),
    );
  }
}