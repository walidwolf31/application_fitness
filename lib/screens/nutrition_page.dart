

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'bouton_accueil.dart';

const _categories = ['Déjeuner', 'Dîner', 'Souper', 'Collations'];
const _nonClasses = 'Non classés';

typedef _Repas = ({String nom, int calories, String? categorie});

class NutritionPage extends StatefulWidget {
  const NutritionPage({super.key});

  @override
  State<NutritionPage> createState() => _NutritionPageState();
}

class _NutritionPageState extends State<NutritionPage> {
  CollectionReference<Map<String, dynamic>>? _collection;
  Stream<QuerySnapshot<Map<String, dynamic>>>? _repasDuJour;
  late final String _jour;
  bool _sauvegardeEnCours = false;

  @override
  void initState() {
    super.initState();

    final date = DateTime.now();
    _jour = '${date.year}-${date.month}-${date.day}';

    final utilisateur = FirebaseAuth.instance.currentUser;
    if (utilisateur != null) {
      final collection = FirebaseFirestore.instance
          .collection('utilisateurs')
          .doc(utilisateur.uid)
          .collection('repas');

      _collection = collection;
      _repasDuJour = collection.where('jour', isEqualTo: _jour).snapshots();
    }
  }

  Future<void> _sauvegarder(Future<void> Function() action) async {
    if (!mounted || _sauvegardeEnCours) return;

    setState(() => _sauvegardeEnCours = true);
    try {
      await action();
    } on FirebaseException {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible de sauvegarder le changement.')),
      );
    } finally {
      if (mounted) setState(() => _sauvegardeEnCours = false);
    }
  }

  Future<void> _ouvrirFormulaire({
    DocumentReference<Map<String, dynamic>>? document,
    _Repas? repasInitial,
  }) async {
    final collection = _collection;
    if (collection == null || _sauvegardeEnCours) return;

    final repas = await showDialog<_Repas>(
      context: context,
      builder: (_) => _FormulaireRepas(repasInitial: repasInitial),
    );
    if (!mounted || repas == null) return;

    final donnees = <String, dynamic>{
      'jour': _jour,
      'nom': repas.nom,
      'calories': repas.calories,
      'categorie': repas.categorie,
    };

    await _sauvegarder(() async {
      if (document == null) {
        await collection.add(donnees);
      } else {
        await document.update(donnees);
      }
    });
  }

  Future<void> _supprimer(
    DocumentReference<Map<String, dynamic>> document,
    String nom,
  ) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (dialogue) => AlertDialog(
        title: const Text('Supprimer le repas ?'),
        content: Text('Veux-tu supprimer « $nom » ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogue, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogue, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (!mounted || confirme != true) return;
    await _sauvegarder(document.delete);
  }

  Widget _section(
    String categorie,
    List<({
      DocumentReference<Map<String, dynamic>> document,
      _Repas repas,
    })> entrees,
  ) {
    final sousTotal = entrees.fold<int>(
      0,
      (somme, entree) => somme + entree.repas.calories,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          ListTile(
            title: Text(categorie),
            trailing: Text('$sousTotal kcal'),
          ),
          if (entrees.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Aucun repas'),
              ),
            ),
          for (final entree in entrees)
            ListTile(
              title: Text(entree.repas.nom),
              subtitle: Text('${entree.repas.calories} kcal'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Modifier le repas',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: _sauvegardeEnCours
                        ? null
                        : () => _ouvrirFormulaire(
                              document: entree.document,
                              repasInitial: entree.repas,
                            ),
                  ),
                  IconButton(
                    tooltip: 'Supprimer le repas',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _sauvegardeEnCours
                        ? null
                        : () => _supprimer(entree.document, entree.repas.nom),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _repasDuJour,
      builder: (context, resultat) {
        final entrees = <({
          DocumentReference<Map<String, dynamic>> document,
          _Repas repas,
        })>[];

        for (final document in resultat.data?.docs ?? []) {
          final donnees = document.data();
          final nom = donnees['nom'];
          final calories = donnees['calories'];
          final categorie = donnees['categorie'];

          if (nom is! String || calories is! int) continue;

          entrees.add((
            document: document.reference,
            repas: (
              nom: nom,
              calories: calories,
              categorie: categorie is String && _categories.contains(categorie)
                  ? categorie
                  : null,
            ),
          ));
        }

        final total = entrees.fold<int>(
          0,
          (somme, entree) => somme + entree.repas.calories,
        );

        return Scaffold(
          appBar: AppBar(
            title: const Text('Nutrition'),
            actions: const [BoutonAccueil()],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _repasDuJour == null ||
                    !resultat.hasData ||
                    resultat.hasError ||
                    _sauvegardeEnCours
                ? null
                : () => _ouvrirFormulaire(),
            icon: const Icon(Icons.add),
            label: const Text('Ajouter un repas'),
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 96),
                children: [
                  if (_repasDuJour == null)
                    const Text('Connecte-toi pour retrouver tes repas.')
                  else if (resultat.hasError)
                    const Text('Impossible de charger les repas.')
                  else if (!resultat.hasData)
                    const Center(child: CircularProgressIndicator())
                  else ...[
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.restaurant_outlined),
                        title: const Text('Total du jour'),
                        subtitle: Text('$total kcal'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    for (final categorie in _categories)
                      _section(
                        categorie,
                        entrees
                            .where((entree) => entree.repas.categorie == categorie)
                            .toList(),
                      ),
                    if (entrees.any((entree) => entree.repas.categorie == null))
                      _section(
                        _nonClasses,
                        entrees
                            .where((entree) => entree.repas.categorie == null)
                            .toList(),
                      ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FormulaireRepas extends StatefulWidget {
  const _FormulaireRepas({this.repasInitial});

  final _Repas? repasInitial;

  @override
  State<_FormulaireRepas> createState() => _FormulaireRepasState();
}

class _FormulaireRepasState extends State<_FormulaireRepas> {
  final _formulaire = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _calories = TextEditingController();
  String? _categorie;

  @override
  void initState() {
    super.initState();
    final repas = widget.repasInitial;
    if (repas == null) return;

    _nom.text = repas.nom;
    _calories.text = repas.calories.toString();
    _categorie = repas.categorie;
  }

  @override
  void dispose() {
    _nom.dispose();
    _calories.dispose();
    super.dispose();
  }

  void _valider() {
    if (!_formulaire.currentState!.validate()) return;

    Navigator.pop<_Repas>(
      context,
      (
        nom: _nom.text.trim(),
        calories: int.parse(_calories.text.trim()),
        categorie: _categorie,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.repasInitial == null ? 'Ajouter un repas' : 'Modifier le repas',
      ),
      scrollable: true,
      content: Form(
        key: _formulaire,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nom,
              decoration: const InputDecoration(labelText: 'Nom du repas'),
              textInputAction: TextInputAction.next,
              validator: (texte) => (texte ?? '').trim().isEmpty
                  ? 'Entre le nom du repas.'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _calories,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Calories (kcal)'),
              validator: (texte) {
                final valeur = int.tryParse((texte ?? '').trim());
                return valeur == null || valeur < 0
                    ? 'Entre un nombre entier supérieur ou égal à zéro.'
                    : null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _categorie,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Catégorie'),
              items: [
                for (final categorie in _categories)
                  DropdownMenuItem(
                    value: categorie,
                    child: Text(categorie),
                  ),
              ],
              onChanged: (valeur) {
                setState(() => _categorie = valeur);
              },
              validator: (valeur) =>
                  valeur == null ? 'Choisis une catégorie.' : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: _valider,
          child: const Text('Enregistrer'),
        ),
      ],
    );
  }
}