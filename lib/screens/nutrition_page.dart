import 'dart:convert';

import 'bouton_accueil.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Repas = ({String nom, int calories});

class NutritionPage extends StatefulWidget {
  const NutritionPage({super.key});

  @override
  State<NutritionPage> createState() => _NutritionPageState();
}

class _NutritionPageState extends State<NutritionPage> {
  final _stockage = SharedPreferencesAsync();

  late final String _cleDuJour;
  List<Repas>? _repas;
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
    setState(() => _erreurChargement = false);

    try {
      final donnees = await _stockage.getStringList(_cleDuJour) ?? [];
      final repas = donnees.map((texte) {
        final entree = jsonDecode(texte) as Map<String, dynamic>;
        return (
          nom: entree['nom'] as String,
          calories: entree['calories'] as int,
        );
      }).toList();

      if (!mounted) return;
      setState(() => _repas = repas);
    } catch (_) {
      if (!mounted) return;
      setState(() => _erreurChargement = true);
    }
  }

  Future<void> _sauvegarder(List<Repas> repas) async {
    setState(() => _sauvegardeEnCours = true);

    try {
      await _stockage.setStringList(_cleDuJour, [
        for (final entree in repas)
          jsonEncode({'nom': entree.nom, 'calories': entree.calories}),
      ]);
      if (!mounted) return;
      setState(() => _repas = repas);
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

  Future<void> _ajouterRepas() async {
    final repas = await showDialog<Repas>(
      context: context,
      builder: (_) => const _FormulaireRepas(),
    );

    if (!mounted || repas == null) return;
    await _sauvegarder([..._repas!, repas]);
  }

  @override
  Widget build(BuildContext context) {
    final repas = _repas;
    final total = repas?.fold(0, (somme, entree) => somme + entree.calories);

    return PopScope(
      canPop: !_sauvegardeEnCours,
      child: Scaffold(
        appBar: AppBar(title: const Text('Nutrition'),
        actions: const [BoutonAccueil()],),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: repas == null || _sauvegardeEnCours ? null : _ajouterRepas,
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
                    onPressed: _charger,
                    child: const Text('Chargement impossible. Réessayer'),
                  )
                else if (repas == null)
                  const Center(child: CircularProgressIndicator())
                else ...[
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.restaurant),
                      title: const Text('Total du jour'),
                      subtitle: Text('$total kcal'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (repas.isEmpty)
                    const Text('Aucun repas enregistré aujourd’hui.'),
                  for (var index = 0; index < repas.length; index++)
                    Card(
                      child: ListTile(
                        title: Text(repas[index].nom),
                        subtitle: Text('${repas[index].calories} kcal'),
                        trailing: IconButton(
                          tooltip: 'Supprimer le repas',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: _sauvegardeEnCours
                              ? null
                              : () => _sauvegarder(
                                  List<Repas>.of(repas)..removeAt(index),
                                ),
                        ),
                      ),
                    ),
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
  const _FormulaireRepas();

  @override
  State<_FormulaireRepas> createState() => _FormulaireRepasState();
}

class _FormulaireRepasState extends State<_FormulaireRepas> {
  final _formulaire = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _calories = TextEditingController();

  @override
  void dispose() {
    _nom.dispose();
    _calories.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un repas'),
      content: Form(
        key: _formulaire,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nom,
              decoration: const InputDecoration(labelText: 'Nom du repas'),
              validator: (texte) => (texte ?? '').trim().isEmpty
                  ? 'Entre le nom du repas.'
                  : null,
            ),
            TextFormField(
              controller: _calories,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Calories (kcal)'),
              validator: (texte) {
                final valeur = int.tryParse((texte ?? '').trim());
                return valeur == null || valeur < 0
                    ? 'Entre un nombre entier positif ou zéro.'
                    : null;
              },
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
          onPressed: () {
            if (!_formulaire.currentState!.validate()) return;
            Navigator.pop<Repas>(
              context,
              (nom: _nom.text.trim(), calories: int.parse(_calories.text.trim())),
            );
          },
          child: const Text('Enregistrer'),
        ),
      ],
    );
  }
}