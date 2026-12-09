import 'package:flutter/material.dart';

import 'statistiques_page.dart';

class SeanceTermineePage extends StatelessWidget {
  const SeanceTermineePage({
    super.key,
    required this.nomExercice,
    required this.duree,
  });

  final String nomExercice;
  final Duration duree;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;
    final minutes = duree.inMinutes;
    final secondes = duree.inSeconds % 60;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Séance terminée'),
        backgroundColor: couleurs.surface,
        foregroundColor: couleurs.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Icon(
                  Icons.check,
                  size: 48,
                  color: couleurs.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Une séance de plus.',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  title: Text(nomExercice),
                  subtitle: Text(
                    'Temps d’entraînement · $minutes min $secondes s',
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  Navigator.push<void>(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const StatistiquesPage(),
                    ),
                  );
                },
                child: const Text('Voir mes statistiques'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Retour à l’accueil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}