import 'package:flutter/material.dart';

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
    final minutes = duree.inMinutes;
    final secondes = duree.inSeconds % 60;

    return Scaffold(
      appBar: AppBar(title: const Text('Séance terminée')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.check_circle_outline, size: 56),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text(nomExercice),
              subtitle: Text('Temps d’entraînement · $minutes min $secondes s'),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Retour à la fiche'),
          ),
        ],
      ),
    );
  }
}