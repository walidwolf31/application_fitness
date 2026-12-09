import 'package:flutter/material.dart';

import 'developpe_epaules_anime.dart';
import 'curl_anime.dart';
import 'rowing_anime.dart';
import 'pompes_animees.dart';
import 'squat_anime.dart';
import 'illustration_exercice.dart';
import 'seance_page.dart';

class ExercicePage extends StatelessWidget {
  const ExercicePage({
  super.key,
  required this.nom,
  required this.groupe,
  required this.description,
  required this.consignes,
});

final String nom;
final String groupe;
final String description;
final List<String> consignes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice'),
        backgroundColor: couleurs.surface,
        foregroundColor: couleurs.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                groupe.toUpperCase(),
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              Text('nom', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              const Text('description'),
              const SizedBox(height: 20),
              Container(
  height: 160,
  decoration: BoxDecoration(
    color: couleurs.surfaceContainerHighest,
    borderRadius: BorderRadius.circular(16),
  ),
child: Center(
  child: switch (nom) {
    'Squat' => SquatAnime(couleur: couleurs.primary),
    'Pompes' => PompesAnimees(couleur: couleurs.primary),
    'Rowing avec haltères' => RowingAnime(couleur: couleurs.primary),
    'Curl avec haltères' => CurlAnime(couleur: couleurs.primary),
    'Développé épaules' => DeveloppeEpaulesAnime(couleur: couleurs.primary),
    _ => CustomPaint(
        size: const Size(128, 112),
        painter: IllustrationExercice(
          nom: nom,
          couleur: couleurs.primary,
        ),
      ),
  },
),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(child: _IndicateurExercice(texte: '3 séries')),
                  SizedBox(width: 12),
                  Expanded(
                    child: _IndicateurExercice(texte: '12 répétitions'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text('Repos · 60 secondes'),
              const SizedBox(height: 16),
              Text('Consignes', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              const Text('1. Place tes pieds à la largeur des épaules.'),
              const Text('2. Plie les genoux et recule les hanches.'),
              const Text('3. Redresse-toi en poussant dans tes pieds.'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const SeancePage(nomExercice: 'nom'),
                  ),
                ),
                child: const Text('Démarrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IndicateurExercice extends StatelessWidget {
  const _IndicateurExercice({required this.texte});

  final String texte;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(texte, textAlign: TextAlign.center),
      ),
    );
  }
}

