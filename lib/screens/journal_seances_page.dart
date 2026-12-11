import 'package:flutter/material.dart';

import '../services/historique_seances.dart';

class JournalSeancesPage extends StatelessWidget {
  const JournalSeancesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final seances = historiqueSeances.seancesRecentes.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Journal des séances')),
      body: seances.isEmpty
          ? const Center(child: Text('Aucune séance terminée.'))
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: ListView.builder(
                  padding: const EdgeInsets.all(24),
                  itemCount: seances.length,
                  itemBuilder: (context, index) {
                    final seance = seances[index];
                    debugPrint('Journal : ${seance.nom} — ${seance.series.length} série(s)');
                    final date = seance.date;
                    final duree = seance.duree;

                    return Card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.fitness_center),
                            title: Text(
                              seance.nom ?? 'Exercice non renseigné',
                            ),
                            subtitle: Text(
                              '${date.day}/${date.month}/${date.year} · '
                              '${duree.inMinutes} min '
                              '${duree.inSeconds % 60} s',
                            ),
                          ),
                          if (seance.series.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (final (numero, serie)
                                      in seance.series.indexed)
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 4),
                                      child: Text(
                                        'Série ${numero + 1} · '
                                        '${serie.repetitions} répétitions'
                                        '${serie.chargeKg == null ? '' : ' à ${serie.chargeKg} kg'}',
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }
}