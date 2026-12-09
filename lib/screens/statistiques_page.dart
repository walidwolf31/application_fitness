import 'package:flutter/material.dart';

import '../services/historique_seances.dart';
import 'journal_seances_page.dart';

class StatistiquesPage extends StatelessWidget {
  const StatistiquesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;
    final nombreSeances = historiqueSeances.nombreSeances;
    final duree = historiqueSeances.dureeTotale;
    final compteurs = historiqueSeances.nombreParJourCetteSemaine();
    final maximum = compteurs.fold<int>(
      1,
      (plusGrand, nombre) => nombre > plusGrand ? nombre : plusGrand,
    );

    const jours = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistiques'),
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
                'Chaque effort compte.',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: const Text('Séances terminées'),
                  subtitle: Text('$nombreSeances'),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: const Text('Temps total d’entraînement'),
                  subtitle: Text(
                    '${duree.inMinutes} min ${duree.inSeconds % 60} s',
                  ),
                ),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
  icon: const Icon(Icons.history),
  label: const Text('Voir mon journal'),
  onPressed: () {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const JournalSeancesPage(),
      ),
    );
  },
),
              Text('Cette semaine', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (int index = 0; index < jours.length; index++)
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('${compteurs[index]}'),
                              const SizedBox(height: 4),
                              Container(
                                width: 18,
                                height: 8 + 80 * (compteurs[index] / maximum),
                                decoration: BoxDecoration(
                                  color: compteurs[index] == 0
                                      ? couleurs.surfaceContainerHighest
                                      : couleurs.primaryContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(jours[index], style: theme.textTheme.labelSmall),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}