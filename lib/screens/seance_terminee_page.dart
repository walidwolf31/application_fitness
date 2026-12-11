import 'package:flutter/material.dart';

import 'statistiques_page.dart';

class EtapeProgramme {
  const EtapeProgramme({
    required this.nom,
    required this.numero,
    required this.total,
    required this.suivant,
    required this.retour,
  });

  final String nom;
  final int numero;
  final int total;
  final VoidCallback? suivant;
  final VoidCallback retour;
}

class SeanceTermineePage extends StatelessWidget {
  const SeanceTermineePage({
    super.key,
    required this.nomExercice,
    required this.duree,
    this.etapeProgramme,
  });

  final String nomExercice;
  final Duration duree;
  final EtapeProgramme? etapeProgramme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;
    final minutes = duree.inMinutes;
    final secondes = duree.inSeconds % 60;
    final etape = etapeProgramme;
    final programmeTermine = etape != null && etape.suivant == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(programmeTermine ? 'Programme terminé' : 'Séance terminée'),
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
                child: Icon(Icons.check, size: 48, color: couleurs.primary),
              ),
              const SizedBox(height: 24),
              Text(
                programmeTermine ? 'Programme terminé' : 'Une séance de plus.',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (etape != null) ...[
                const SizedBox(height: 8),
                Text('${etape.nom} · ${etape.numero} sur ${etape.total}'),
              ],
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
              if (etape != null) ...[
                FilledButton.icon(
                  onPressed: etape.suivant ?? etape.retour,
                  icon: Icon(programmeTermine ? Icons.check : Icons.arrow_forward),
                  label: Text(
                    programmeTermine ? 'Retour au programme' : 'Exercice suivant',
                  ),
                ),
                const SizedBox(height: 8),
              ],
              OutlinedButton(
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const StatistiquesPage(),
                  ),
                ),
                child: const Text('Voir mes statistiques'),
              ),
              TextButton(
                onPressed: () => Navigator.popUntil(
                  context,
                  (route) => route.isFirst,
                ),
                child: const Text('Retour à l’accueil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
