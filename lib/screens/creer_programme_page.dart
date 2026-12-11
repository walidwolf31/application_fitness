import 'package:flutter/material.dart';

import 'bouton_accueil.dart';
import 'detail_programme_page.dart';

typedef _ExercicePlanifie = ({String nom, int repetitions});

typedef _SeancePlanifiee = ({
  String nom,
  List<_ExercicePlanifie> exercices,
});

enum _SexeCalcul {
  femme('Femme', -161),
  homme('Homme', 5);

  const _SexeCalcul(this.libelle, this.constante);
  final String libelle;
  final int constante;

  @override
  String toString() => libelle;
}

enum _Activite {
  faible('Peu actif', 1.4),
  moyenne('Modérément actif', 1.6),
  elevee('Très actif', 1.8);

  const _Activite(this.libelle, this.facteur);
  final String libelle;
  final double facteur;

  @override
  String toString() => libelle;
}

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
  final _age = TextEditingController();
  final _semaines = TextEditingController();

  String _objectif = 'Prise de masse';
  String _niveau = 'Débutant';
  String _materiel = 'Sans matériel';
  int _jours = 3;

  bool _estimerCalories = false;
  _SexeCalcul? _sexe;
  _Activite _activite = _Activite.moyenne;

  List<_SeancePlanifiee> _planning = [];
  String? _resume;
  String? _resultatCalories;
  int _series = 2;

  @override
  void dispose() {
    _poidsActuel.dispose();
    _taille.dispose();
    _poidsCible.dispose();
    _age.dispose();
    _semaines.dispose();
    super.dispose();
  }

  double? _lireNombre(String? texte) {
    return double.tryParse((texte ?? '').trim().replaceAll(',', '.'));
  }

  Widget _champNombre(String titre, TextEditingController controleur) {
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

  Widget _champEntier(
    String titre,
    TextEditingController controleur, {
    required int minimum,
    required int maximum,
  }) {
    return TextFormField(
      controller: controleur,
      decoration: InputDecoration(labelText: titre),
      keyboardType: TextInputType.number,
      validator: (texte) {
        final valeur = int.tryParse((texte ?? '').trim());
        if (valeur == null || valeur < minimum || valeur > maximum) {
          return 'Entre un nombre entier de $minimum à $maximum.';
        }
        return null;
      },
    );
  }

  Widget _choix<T>(
    String titre,
    T? valeur,
    List<T> options,
    ValueChanged<T> modifier,
  ) {
    return DropdownButtonFormField<T>(
      initialValue: valeur,
      isExpanded: true,
      decoration: InputDecoration(labelText: titre),
      items: [
        for (final option in options)
          DropdownMenuItem<T>(value: option, child: Text('$option')),
      ],
      validator: (choix) => choix == null ? 'Sélectionne une option.' : null,
      onChanged: (choix) {
        if (choix != null) {
          setState(() => modifier(choix));
        }
      },
    );
  }

  String _calculerObjectifCalorique() {
    final poids = _lireNombre(_poidsActuel.text)!;
    final cible = _lireNombre(_poidsCible.text)!;
    final tailleCm = _lireNombre(_taille.text)!;
    final age = int.parse(_age.text.trim());
    final semaines = int.parse(_semaines.text.trim());

    if (tailleCm < 120 || tailleCm > 230 ||
        poids < 35 || poids > 250 || cible < 35 || cible > 250) {
      return 'Vérifie les unités et les mesures. '
          'Ces valeurs sont hors des limites du calcul.';
    }

    final tailleMetres = tailleCm / 100;
    final tailleCarree = tailleMetres * tailleMetres;
    if (poids / tailleCarree < 18.5 || cible / tailleCarree < 18.5) {
      return 'Estimation indisponible pour le poids actuel ou le poids cible.';
    }

        final repos = 10 * poids + 6.25 * tailleCm - 5 * age + _sexe!.constante;
    final maintien = repos * _activite.facteur;
    final caloriesMaintien = (maintien / 50).round() * 50;

        final variation = cible - poids;
    final ajustement = variation * 7700 / (semaines * 7);
    final objectif = maintien + ajustement;

    if (objectif <= 0) {
      return 'Ce délai donne un résultat inférieur ou égal à 0 kcal par jour.';
    }

    final calories = (objectif / 50).round() * 50;

    if (ajustement.abs() > 500 || objectif < 1500) {
      return 'Simulation théorique · environ $calories kcal par jour\n'
          'Délai saisi · $semaines semaines\n'
          'Ce délai donne une estimation très éloignée de tes besoins habituels. Évite d’utiliser ce chiffre comme objectif quotidien.';
    }

    return 'Objectif estimé · environ $calories kcal par jour\n'
        'Délai saisi · $semaines semaines';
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
        if (avecHalteres) (nom: 'Curl avec haltères', repetitions: 12),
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

    final resultatCalories =
        _estimerCalories ? _calculerObjectifCalorique() : null;

    setState(() {
      _planning = planning;
      _series = _niveau == 'Débutant' ? 2 : 3;
      _resultatCalories = resultatCalories;
      _resume = '$_objectif · $_jours jours par semaine\n'
          '${_poidsActuel.text.trim()} kg → ${_poidsCible.text.trim()} kg'
          ' · ${_taille.text.trim()} cm';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resultatCalories = _resultatCalories;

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
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Estimer mon objectif calorique'),
                      subtitle: const Text(
                        'Pour les adultes de 19 à 78 ans, hors grossesse '
                        'et allaitement.',
                      ),
                      value: _estimerCalories,
                      onChanged: (activer) {
                        setState(() {
                          _estimerCalories = activer;
                          if (!activer) _resultatCalories = null;
                        });
                      },
                    ),
                    if (_estimerCalories) ...[
                      _champEntier('Âge', _age, minimum: 19, maximum: 78),
                      _choix<_SexeCalcul>(
                        'Sexe utilisé pour le calcul',
                        _sexe,
                        _SexeCalcul.values,
                        (valeur) => _sexe = valeur,
                      ),
                      _choix<_Activite>(
                        'Activité quotidienne habituelle',
                        _activite,
                        _Activite.values,
                        (valeur) => _activite = valeur,
                      ),
                      _champEntier(
                        'Délai souhaité (semaines)',
                        _semaines,
                        minimum: 1,
                        maximum: 104,
                      ),
                    ],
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
                if (resultatCalories != null)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.restaurant),
                      title: const Text('Objectif calorique estimé'),
                      subtitle: Text(resultatCalories),
                    ),
                  ),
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
                                  objectifs: {
                                    for (final exercice in seance.exercices)
                                      exercice.nom: (
                                        series: _series,
                                        repetitions: exercice.repetitions,
                                      ),
                                  },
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