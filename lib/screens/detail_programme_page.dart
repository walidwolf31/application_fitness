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
  const DetailProgrammePage({super.key, required this.nom});

  final String nom;

  static const _parcours = <String, List<String>>{
    'haut du corps': ['Pompes', 'Rowing avec haltères', 'Curl avec haltères'],
    'bas du corps': ['Squat', 'Fentes arrière', 'Pont fessier'],
    'cardio': ['Jumping jacks', 'Montées de genoux'],
    'prise de masse': [
      'Développé couché avec haltères',
      'Rowing avec haltères',
      'Développé épaules',
    ],
    'perte de poids': ['Squat', 'Pompes inclinées', 'Fentes arrière'],
    'force': ['Squat', 'Développé couché avec haltères', 'Rowing avec haltères'],
  };

  ExercicePage _fiche(_Exercice exercice, {EtapeProgramme? etape}) {
    return ExercicePage(
      nom: exercice.nom,
      groupe: exercice.groupe,
      description: exercice.description,
      consignes: exercice.consignes,
      etapeProgramme: etape,
    );
  }

  void _demarrer(BuildContext context, List<_Exercice> exercices) {
    final navigator = Navigator.of(context);
    final routeProgramme = ModalRoute.of(context)!;

    void ouvrirEtape(int index) {
      final dernier = index == exercices.length - 1;
      final etape = EtapeProgramme(
        nom: nom,
        numero: index + 1,
        total: exercices.length,
        suivant: dernier ? null : () => ouvrirEtape(index + 1),
        retour: () => navigator.popUntil(
          (route) => identical(route, routeProgramme),
        ),
      );

      navigator.pushAndRemoveUntil<void>(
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
    final noms = _parcours[nom.trim().toLowerCase()] ?? const <String>[];
    final exercicesParNom = <String, _Exercice>{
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
              : ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    FilledButton.icon(
                      onPressed: () => _demarrer(context, exercices),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Démarrer le programme'),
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
                ),
        ),
      ),
    );
  }
}
