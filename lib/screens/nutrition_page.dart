import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final _stockage = SharedPreferencesAsync();

  late final String _cleDuJour;
  List<_Repas>? _repas;
  bool _erreurChargement = false;
  bool _sauvegardeEnCours = false;

  @override
  void initState() {
    super.initState();
    final date = DateTime.now();
    _cleDuJour = 'fitness.repas.${date.year}-${date.month}-${date.day}';
    _charger();
  }

  Future<void> _charger() async {
    try {
      final donnees = await _stockage.getStringList(_cleDuJour) ?? [];
      final repas = donnees.map((texte) {
        final entree = jsonDecode(texte) as Map<String, dynamic>;
        final categorie = entree['categorie'];

        return (
          nom: entree['nom'] as String,
          calories: entree['calories'] as int,
          categorie: categorie is String && _categories.contains(categorie)
              ? categorie
              : null,
        );
      }).toList();

      if (!mounted) return;
      setState(() => _repas = repas);
    } catch (_) {
      if (!mounted) return;
      setState(() => _erreurChargement = true);
    }
  }

  Future<void> _enregistrer(List<_Repas> nouvelleListe) async {
    if (_sauvegardeEnCours) return;
    setState(() => _sauvegardeEnCours = true);

    try {
      await _stockage.setStringList(_cleDuJour, [
        for (final repas in nouvelleListe)
          jsonEncode({
            'nom': repas.nom,
            'calories': repas.calories,
            'categorie': repas.categorie,
          }),
      ]);

      if (!mounted) return;
      setState(() => _repas = nouvelleListe);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible de sauvegarder les repas.')),
      );
    } finally {
      if (mounted) {
        setState(() => _sauvegardeEnCours = false);
      }
    }
  }

  Future<void> _ouvrirFormulaire({int? index}) async {
    final repas = _repas;
    if (repas == null || _sauvegardeEnCours) return;

    final resultat = await showDialog<_Repas>(
      context: context,
      builder: (_) => _FormulaireRepas(
        repasInitial: index == null ? null : repas[index],
      ),
    );

    if (!mounted || resultat == null) return;

    final nouvelleListe = List<_Repas>.of(repas);
    if (index == null) {
      nouvelleListe.add(resultat);
    } else {
      nouvelleListe[index] = resultat;
    }

    await _enregistrer(nouvelleListe);
  }

  Future<void> _supprimer(int index) async {
    final repas = _repas;
    if (repas == null || _sauvegardeEnCours) return;

    final confirme = await showDialog<bool>(
      context: context,
      builder: (dialogue) => AlertDialog(
        title: const Text('Supprimer le repas ?'),
        content: Text('Veux-tu supprimer « ${repas[index].nom} » ?'),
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
    await _enregistrer(List<_Repas>.of(repas)..removeAt(index));
  }

  Widget _section(String categorie, List<_Repas> repas) {
    final entrees = repas.indexed
        .where((entree) => (entree.$2.categorie ?? _nonClasses) == categorie)
        .toList();

    final sousTotal = entrees.fold<int>(
      0,
      (somme, entree) => somme + entree.$2.calories,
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
          for (final (index, entree) in entrees)
            ListTile(
              title: Text(entree.nom),
              subtitle: Text('${entree.calories} kcal'),
              onTap: _sauvegardeEnCours
                  ? null
                  : () => _ouvrirFormulaire(index: index),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Modifier le repas',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: _sauvegardeEnCours
                        ? null
                        : () => _ouvrirFormulaire(index: index),
                  ),
                  IconButton(
                    tooltip: 'Supprimer le repas',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _sauvegardeEnCours
                        ? null
                        : () => _supprimer(index),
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
    final repas = _repas;
    final total = repas?.fold<int>(
      0,
      (somme, entree) => somme + entree.calories,
    ) ?? 0;

    return PopScope(
      canPop: !_sauvegardeEnCours,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Nutrition'),
          actions: const [BoutonAccueil()],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: repas == null || _sauvegardeEnCours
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
                if (_erreurChargement)
                  FilledButton(
                    onPressed: () {
                      setState(() => _erreurChargement = false);
                      _charger();
                    },
                    child: const Text('Chargement impossible. Réessayer'),
                  )
                else if (repas == null)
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
                    _section(categorie, repas),
                  if (repas.any((entree) => entree.categorie == null))
                    _section(_nonClasses, repas),
                ],
              ],
            ),
          ),
        ),
      ),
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