import 'package:flutter/material.dart';

import '../services/historique_seances.dart';

class StatistiquesPage extends StatelessWidget {
  const StatistiquesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nombreSeances = historiqueSeances.nombreSeances;
    final dureeTotale = historiqueSeances.dureeTotale;
    final minutes = dureeTotale.inMinutes;
    final secondes = dureeTotale.inSeconds % 60;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
              subtitle: Text('$minutes min $secondes s'),
            ),
          ),
        ],
      ),
    );
  }
}