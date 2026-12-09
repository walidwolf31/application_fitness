import 'package:flutter/material.dart';

import 'exercice_page.dart';

class EntrainementsPage extends StatefulWidget {
  const EntrainementsPage({super.key});

  @override
  State<EntrainementsPage> createState() => _EntrainementsPageState();
}

class _EntrainementsPageState extends State<EntrainementsPage> {
  String? _groupeSelectionne;

  static const _exercices = [
    (
      nom: 'Squat',
      groupe: 'Jambes',
      description: 'Un mouvement essentiel pour les jambes.',
      consignes: [
        'Place tes pieds à la largeur des épaules.',
        'Plie les genoux et recule les hanches.',
        'Redresse-toi en poussant dans tes pieds.',
      ],
    ),
    (
      nom: 'Pompes',
      groupe: 'Pectoraux',
      description: 'Un exercice de poussée au poids du corps.',
      consignes: [
        'Place les mains au sol et garde le corps aligné.',
        'Plie les coudes pour descendre avec contrôle.',
        'Pousse sur tes mains pour remonter.',
      ],
    ),
    (
      nom: 'Rowing avec haltères',
      groupe: 'Dos',
      description: 'Un exercice de tirage pour le dos.',
      consignes: [
        'Penche le buste en reculant les hanches.',
        'Tire les haltères vers les côtes.',
        'Redescends les haltères avec contrôle.',
      ],
    ),
    (
      nom: 'Curl avec haltères',
      groupe: 'Bras',
      description: 'Un exercice ciblé sur les biceps.',
      consignes: [
        'Garde les coudes près du corps.',
        'Plie les coudes pour monter les haltères.',
        'Redescends sans balancer le buste.',
      ],
    ),
    (
      nom: 'Développé épaules',
      groupe: 'Épaules',
      description: 'Un exercice de poussée avec haltères.',
      consignes: [
        'Tiens les haltères à hauteur des épaules.',
        'Pousse les haltères vers le haut avec contrôle.',
        'Ramène-les à hauteur des épaules.',
      ],
    ),
    (
      nom: 'Fentes arrière',
      groupe: 'Jambes',
      description: 'Un exercice pour les cuisses et les fessiers.',
      consignes: [
        'Fais un pas en arrière et plie les deux genoux.',
        'Pousse sur ton pied avant pour revenir debout.',
      ],
    ),
    (
      nom: 'Pont fessier',
      groupe: 'Jambes',
      description: 'Un exercice au sol pour les fessiers.',
      consignes: [
        'Allonge-toi sur le dos, les genoux pliés et les pieds au sol.',
        'Soulève les hanches, puis redescends avec contrôle.',
      ],
    ),
    (
      nom: 'Développé couché avec haltères',
      groupe: 'Pectoraux',
      description: 'Un mouvement de poussée sur un banc.',
      consignes: [
        'Allonge-toi sur le banc avec les pieds au sol.',
        'Pousse les haltères vers le haut, puis redescends lentement.',
      ],
    ),
    (
      nom: 'Pompes inclinées',
      groupe: 'Pectoraux',
      description: 'Une variante des pompes avec les mains surélevées.',
      consignes: [
        'Pose les mains sur un support stable et garde le corps aligné.',
        'Approche la poitrine du support, puis repousse-toi.',
      ],
    ),
    (
      nom: 'Tirage vertical',
      groupe: 'Dos',
      description: 'Un exercice de tirage à la poulie.',
      consignes: [
        'Assieds-toi et saisis la barre au-dessus de toi.',
        'Tire la barre vers le haut de la poitrine, puis remonte lentement.',
      ],
    ),
    (
      nom: 'Rowing à un bras',
      groupe: 'Dos',
      description: 'Un tirage avec haltère, un côté à la fois.',
      consignes: [
        'Prends appui sur un banc avec ta main libre.',
        'Tire le coude vers la hanche, puis redescends l’haltère.',
      ],
    ),
    (
      nom: 'Curl marteau',
      groupe: 'Bras',
      description: 'Un curl avec les paumes tournées vers le corps.',
      consignes: [
        'Tiens les haltères avec les paumes face à face.',
        'Plie les coudes, puis redescends sans balancer le buste.',
      ],
    ),
    (
      nom: 'Extension triceps à la poulie',
      groupe: 'Bras',
      description: 'Un exercice ciblé sur les triceps.',
      consignes: [
        'Garde les coudes près du corps.',
        'Pousse la poignée vers le bas, puis laisse-la remonter lentement.',
      ],
    ),
    (
      nom: 'Élévations latérales',
      groupe: 'Épaules',
      description: 'Un exercice pour le côté des épaules.',
      consignes: [
        'Tiens les haltères le long du corps, coudes légèrement pliés.',
        'Monte les bras sur les côtés à hauteur des épaules, puis redescends.',
      ],
    ),
    (
      nom: 'Oiseau avec haltères',
      groupe: 'Épaules',
      description: 'Un exercice pour l’arrière des épaules.',
      consignes: [
        'Penche le buste en reculant les hanches.',
        'Écarte les bras sur les côtés, puis redescends avec contrôle.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final groupes = _exercices.map((exercice) => exercice.groupe).toSet();
    final exercicesVisibles = _exercices.where(
      (exercice) =>
          _groupeSelectionne == null || exercice.groupe == _groupeSelectionne,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Entraînements'),
        backgroundColor: couleurs.surface,
        foregroundColor: couleurs.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Tous'),
                    selected: _groupeSelectionne == null,
                    onSelected: (_) {
                      setState(() => _groupeSelectionne = null);
                    },
                  ),
                  for (final groupe in groupes)
                    ChoiceChip(
                      label: Text(groupe),
                      selected: _groupeSelectionne == groupe,
                      onSelected: (selectionne) {
                        setState(() {
                          _groupeSelectionne = selectionne ? groupe : null;
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: 16),
              for (final exercice in exercicesVisibles)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.fitness_center),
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
                ),
            ],
          ),
        ),
      ),
    );
  }
}
