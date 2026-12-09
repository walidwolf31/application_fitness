import 'package:flutter/material.dart';

import '../services/historique_seances.dart';

class JournalSeancesPage extends StatelessWidget {
  const JournalSeancesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final seances = historiqueSeances.seancesRecentes;

    return Scaffold(
      appBar: AppBar(title: const Text('Journal des séances')),
      body: seances.isEmpty
          ? const Center(child: Text('Aucune séance terminée.'))
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    for (final seance in seances)
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.fitness_center),
                          title: Text(seance.nom ?? 'Exercice non renseigné'),
                          subtitle: Text(
                            '${seance.date.day}/${seance.date.month}/'
                            '${seance.date.year} · '
                            '${seance.duree.inMinutes} min '
                            '${seance.duree.inSeconds % 60} s',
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