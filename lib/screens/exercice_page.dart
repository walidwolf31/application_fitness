import 'package:flutter/material.dart';

import 'bouton_accueil.dart';
import 'curl_anime.dart';
import 'developpe_epaules_anime.dart';
import 'exercices_animes.dart';
import 'pompes_animees.dart';
import 'rowing_anime.dart';
import 'seance_page.dart';
import 'seance_terminee_page.dart';
import 'squat_anime.dart';

class ExercicePage extends StatelessWidget {
  const ExercicePage({
    super.key,
    required this.nom,
    required this.groupe,
    required this.description,
    required this.consignes,
    this.series = 3,
  this.repetitions = 12,
    this.etapeProgramme,
  });

  final String nom;
  final String groupe;
  final String description;
  final List<String> consignes;
  final int series;
final int repetitions;
  final EtapeProgramme? etapeProgramme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;
    final etape = etapeProgramme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice'),
        actions: const [BoutonAccueil()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (etape != null) ...[
                Text(
                  '${etape.nom} · Exercice ${etape.numero} sur ${etape.total}',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 12),
              ],
              Text(
                groupe.toUpperCase(),
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              Text(nom, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(description),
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
                    'Rowing avec haltères' =>
                      RowingAnime(couleur: couleurs.primary),
                    'Curl avec haltères' =>
                      CurlAnime(couleur: couleurs.primary),
                    'Développé épaules' =>
                      DeveloppeEpaulesAnime(couleur: couleurs.primary),
                    _ => ExerciceAnime(nom: nom, couleur: couleurs.primary),
                  },
                ),
              ),
              const SizedBox(height: 16),
             Row(
  children: [
    Expanded(
      child: _IndicateurExercice(texte: '$series séries'),
    ),
    const SizedBox(width: 12),
    Expanded(
      child: _IndicateurExercice(texte: '$repetitions répétitions'),
    ),
  ],
),
              const SizedBox(height: 12),
              const Text('Repos · 60 secondes'),
              const SizedBox(height: 16),
              Text('Consignes', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              for (final (index, consigne) in consignes.indexed)
                Text('${index + 1}. $consigne'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => SeancePage(
                      nomExercice: nom,
                      etapeProgramme: etape,
                    ),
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
