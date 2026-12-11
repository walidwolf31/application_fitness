import 'package:flutter/material.dart';

import '../services/catalogue_exercices.dart';
import 'exercice_page.dart';
import 'seance_terminee_page.dart';

typedef _Exercice = ({
  String nom,
  String groupe,
  String description,
  List<String> consignes,
});

class DetailProgrammePage extends StatelessWidget {
  const DetailProgrammePage({
    super.key,
    required this.nom,
    this.exercicesPredefinis,
    this.objectifs = const {},
  });

  final String nom;
  final List<String>? exercicesPredefinis;
  final Map<String, ({int series, int repetitions})> objectifs;


  static const _seancesPriseDeMasse = <String, List<String>>{
    'Haut du corps': [
      'Développé couché avec haltères',
      'Rowing avec haltères',
      'Développé épaules',
      'Curl avec haltères',
    ],
    'Bas du corps': [
      'Squat',
      'Fentes arrière',
      'Pont fessier',
    ],
    'Corps entier': [
      'Squat',
      'Pompes',
      'Tirage vertical',
      'Élévations latérales',
    ],
  };

static const _seancesPerteDeGras = <String, List<String>>{
  'Renforcement complet': [
    'Squat',
    'Pompes inclinées',
    'Rowing avec haltères',
    'Pont fessier',
  ],
  'Cardio': [
    'Jumping jacks',
    'Montées de genoux',
  ],
  'Renforcement + cardio': [
    'Fentes arrière',
    'Pompes',
    'Rowing à un bras',
    'Jumping jacks',
  ],
};
  static const _parcours = <String, List<String>>{
    'haut du corps': ['Pompes', 'Rowing avec haltères', 'Curl avec haltères'],
    'bas du corps': ['Squat', 'Fentes arrière', 'Pont fessier'],
    'cardio': ['Jumping jacks', 'Montées de genoux'],
    'perte de poids': ['Squat', 'Pompes inclinées', 'Fentes arrière'],
    'force': ['Squat', 'Développé couché avec haltères', 'Rowing avec haltères'],
  };

    ExercicePage _fiche(_Exercice exercice, {EtapeProgramme? etape}) {
    final objectif = objectifs[exercice.nom];

    return ExercicePage(
      nom: exercice.nom,
      groupe: exercice.groupe,
      description: exercice.description,
      consignes: exercice.consignes,
      etapeProgramme: etape,
      series: objectif?.series ?? 3,
      repetitions: objectif?.repetitions ?? 12,
    );
  }


  void _demarrer(BuildContext context, List<_Exercice> exercices) {
    final navigateur = Navigator.of(context);
    final routeProgramme = ModalRoute.of(context)!;

    void ouvrirEtape(int index) {
      final dernier = index == exercices.length - 1;
      final etape = EtapeProgramme(
        nom: nom,
        numero: index + 1,
        total: exercices.length,
        suivant: dernier ? null : () => ouvrirEtape(index + 1),
        retour: () => navigateur.popUntil(
          (route) => identical(route, routeProgramme),
        ),
      );

      navigateur.pushAndRemoveUntil<void>(
        MaterialPageRoute<void>(
          builder: (_) => _fiche(exercices[index], etape: etape),
        ),
        (route) => identical(route, routeProgramme),
      );
    }

    ouvrirEtape(0);
  }

  @override
  Widget build(BuildContext context) {
    final nomNormalise = nom.trim().toLowerCase();
    final seancesDuProgramme = switch (nomNormalise) {
  'prise de masse' => _seancesPriseDeMasse,
  'perte de gras' => _seancesPerteDeGras,
  _ => null,
};

    final noms = exercicesPredefinis ??
        _parcours[nomNormalise] ??
        const <String>[];

    final exercicesParNom = <String, _Exercice>{
      for (final exercice in catalogueExercices) exercice.nom: exercice,
    };
    final exercices = noms.map((nom) => exercicesParNom[nom]).nonNulls.toList();

    return Scaffold(
      appBar: AppBar(title: Text(nom)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (seancesDuProgramme != null && exercicesPredefinis == null) ...[
                Text(
                  'Choisis ta séance',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                for (final (index, seance)
                    in seancesDuProgramme.entries.indexed)
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(seance.key),
                      subtitle: Text('${seance.value.length} exercices'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => DetailProgrammePage(
                            nom: seance.key,
                            exercicesPredefinis: seance.value,
                          ),
                        ),
                      ),
                    ),
                  ),
              ] else if (exercices.isEmpty)
                const Text('Aucun exercice associé à ce programme.')
              else ...[
                FilledButton.icon(
                  onPressed: () => _demarrer(context, exercices),
                  icon: const Icon(Icons.play_arrow),
                  label: Text(
                    exercicesPredefinis == null
                        ? 'Démarrer le programme'
                        : 'Démarrer la séance',
                  ),
                ),
                const SizedBox(height: 16),
                for (final (index, exercice) in exercices.indexed)
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(exercice.nom),
                      subtitle: Text(exercice.groupe),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => _fiche(exercice),
                        ),
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}