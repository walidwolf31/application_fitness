import 'package:flutter/material.dart';

import '../services/catalogue_exercices.dart';
import 'exercice_page.dart';

class DetailProgrammePage extends StatelessWidget {
  const DetailProgrammePage({super.key, required this.nom});

  final String nom;

  static const _parcours = <String, List<String>>{
    'haut du corps': [
      'Pompes',
      'Rowing avec haltères',
      'Curl avec haltères',
    ],
    'bas du corps': [
      'Squat',
      'Fentes arrière',
      'Pont fessier',
    ],
    'cardio': [
      'Pompes inclinées',
      'Fentes arrière',
    ],
    'prise de masse': [
      'Développé couché avec haltères',
      'Rowing avec haltères',
      'Développé épaules',
    ],
    'perte de poids': [
      'Squat',
      'Pompes inclinées',
      'Fentes arrière',
    ],
    'force': [
      'Squat',
      'Développé couché avec haltères',
      'Rowing avec haltères',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final noms = _parcours[nom.trim().toLowerCase()] ?? const <String>[];
    final exercicesParNom = {
      for (final exercice in catalogueExercices) exercice.nom: exercice,
    };
    final exercices = noms.map((nom) => exercicesParNom[nom]).nonNulls.toList();

    return Scaffold(
      appBar: AppBar(title: Text(nom)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: exercices.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('Aucun exercice associé à ce programme.'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(24),
                  itemCount: exercices.length,
                  itemBuilder: (context, index) {
                    final exercice = exercices[index];

                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text(exercice.nom),
                        subtitle: Text(exercice.groupe),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.push<void>(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => ExercicePage(
                              nom: exercice.nom,
                              groupe: exercice.groupe,
                              description: exercice.description,
                              consignes: exercice.consignes,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}