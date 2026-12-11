import 'package:flutter/material.dart';

import 'bouton_accueil.dart';
import 'detail_programme_page.dart';

typedef _ExercicePlanifie = ({String nom, int repetitions});

typedef _SeancePlanifiee = ({
  String nom,
  List<_ExercicePlanifie> exercices,
});

class CreerProgrammePage extends StatefulWidget {
  const CreerProgrammePage({super.key});

  @override
  State<CreerProgrammePage> createState() => _CreerProgrammePageState();
}

class _CreerProgrammePageState extends State<CreerProgrammePage> {
  final _formulaire = GlobalKey<FormState>();
  final _poidsActuel = TextEditingController();
  final _taille = TextEditingController();
  final _poidsCible = TextEditingController();

  String _objectif = 'Prise de masse';
  String _niveau = 'Débutant';
  String _materiel = 'Sans matériel';
  int _jours = 3;

  List<_SeancePlanifiee> _planning = [];
  String? _resume;
  int _series = 2;

  @override
  void dispose() {
    _poidsActuel.dispose();
    _taille.dispose();
    _poidsCible.dispose();
    super.dispose();
  }

  double? _lireNombre(String? texte) {
    return double.tryParse((texte ?? '').trim().replaceAll(',', '.'));
  }

  Widget _champNombre(
    String titre,
    TextEditingController controleur,
  ) {
    return TextFormField(
      controller: controleur,
      decoration: InputDecoration(labelText: titre),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      validator: (texte) {
        final valeur = _lireNombre(texte);
        if (valeur == null || !valeur.isFinite || valeur <= 0) {
          return 'Entre un nombre positif.';
        }
        return null;
      },
    );
  }

  Widget _choix<T>(
    String titre,
    T valeur,
    List<T> options,
    ValueChanged<T> modifier,
  ) {
    return DropdownButtonFormField<T>(
      initialValue: valeur,
      isExpanded: true,
      decoration: InputDecoration(labelText: titre),
      items: [
        for (final option in options)
          DropdownMenuItem<T>(
            value: option,
            child: Text('$option'),
          ),
      ],
      onChanged: (choix) {
        if (choix != null) {
          setState(() => modifier(choix));
        }
      },
    );
  }

  void _genererProgramme() {
    if (!_formulaire.currentState!.validate()) return;

    final avecHalteres = _materiel == 'Haltères';
    final masse = _objectif == 'Prise de masse';
    final ajouterCardio = _objectif == 'Perte de gras';
    final repetitions = masse ? 10 : 12;

    final hautDuCorps = (
      nom: 'Haut du corps',
      exercices: <_ExercicePlanifie>[
        (
          nom: avecHalteres ? 'Rowing avec haltères' : 'Pompes inclinées',
          repetitions: repetitions,
        ),
        (
          nom: avecHalteres ? 'Développé épaules' : 'Pompes',
          repetitions: repetitions,
        ),
        if (avecHalteres)
          (nom: 'Curl avec haltères', repetitions: 12),
      ],
    );

    final basDuCorps = (
      nom: 'Bas du corps',
      exercices: <_ExercicePlanifie>[
        (nom: 'Squat', repetitions: repetitions),
        (nom: 'Fentes arrière', repetitions: 8),
        (nom: 'Pont fessier', repetitions: 12),
      ],
    );

    final corpsEntier = (
      nom: 'Corps entier',
      exercices: <_ExercicePlanifie>[
        (nom: 'Squat', repetitions: repetitions),
        (nom: 'Pompes inclinées', repetitions: repetitions),
        (
          nom: avecHalteres ? 'Rowing avec haltères' : 'Pont fessier',
          repetitions: repetitions,
        ),
        if (ajouterCardio) (nom: 'Jumping jacks', repetitions: 15),
      ],
    );

    final cardio = (
      nom: 'Cardio',
      exercices: <_ExercicePlanifie>[
        (nom: 'Jumping jacks', repetitions: 15),
        (nom: 'Montées de genoux', repetitions: 20),
      ],
    );

    final planning = switch (_jours) {
      2 => [corpsEntier, corpsEntier],
      3 => [hautDuCorps, basDuCorps, corpsEntier],
      _ => [
          hautDuCorps,
          basDuCorps,
          corpsEntier,
          ajouterCardio ? cardio : hautDuCorps,
        ],
    };

    setState(() {
      _planning = planning;
      _series = _niveau == 'Débutant' ? 2 : 3;
      _resume = '$_objectif · $_jours jours par semaine\n'
          '${_poidsActuel.text.trim()} kg → ${_poidsCible.text.trim()} kg'
          ' · ${_taille.text.trim()} cm';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer mon programme'),
        actions: const [BoutonAccueil()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Form(
                key: _formulaire,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _champNombre('Poids actuel (kg)', _poidsActuel),
                    _champNombre('Taille (cm)', _taille),
                    _champNombre('Poids cible (kg)', _poidsCible),
                    _choix<String>(
                      'Objectif',
                      _objectif,
                      ['Prise de masse', 'Perte de gras', 'Maintien'],
                      (valeur) => _objectif = valeur,
                    ),
                    _choix<String>(
                      'Niveau',
                      _niveau,
                      ['Débutant', 'Intermédiaire'],
                      (valeur) => _niveau = valeur,
                    ),
                    _choix<String>(
                      'Matériel',
                      _materiel,
                      ['Sans matériel', 'Haltères'],
                      (valeur) => _materiel = valeur,
                    ),
                    _choix<int>(
                      'Jours disponibles par semaine',
                      _jours,
                      [2, 3, 4],
                      (valeur) => _jours = valeur,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _genererProgramme,
                      child: const Text('Générer mon programme'),
                    ),
                  ],
                ),
              ),
              if (_resume != null) ...[
                const SizedBox(height: 24),
                Text('Mon planning', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(_resume!),
                const SizedBox(height: 12),
                for (final (index, seance) in _planning.indexed)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Séance ${index + 1} — ${seance.nom}',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          for (final exercice in seance.exercices)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                '${exercice.nom} · '
                                '$_series × ${exercice.repetitions}'
                                '${exercice.nom == 'Fentes arrière' ? ' par côté' : ''}',
                              ),
                            ),
                          TextButton.icon(
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Ouvrir la séance'),
                            onPressed: () => Navigator.push<void>(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => DetailProgrammePage(
                                  nom: seance.nom,
                                  exercicesPredefinis: [
                                    for (final exercice in seance.exercices)
                                      exercice.nom,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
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