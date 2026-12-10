import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/historique_seances.dart';

class TableauDeBordAccueil extends StatefulWidget {
  const TableauDeBordAccueil({super.key});

  @override
  State<TableauDeBordAccueil> createState() => _TableauDeBordAccueilState();
}

class _TableauDeBordAccueilState extends State<TableauDeBordAccueil> {
  late final Future<int> _calories = _lireCaloriesDuJour();

  Future<int> _lireCaloriesDuJour() async {
    final date = DateTime.now();
    final cle = 'fitness.repas.${date.year}-${date.month}-${date.day}';
    final repas = await SharedPreferencesAsync().getStringList(cle);

    return (repas ?? const <String>[]).fold<int>(0, (total, texte) {
      final entree = jsonDecode(texte) as Map<String, dynamic>;
      return total + (entree['calories'] as int);
    });
  }

  @override
  Widget build(BuildContext context) {
    final nombreSeances = historiqueSeances
        .nombreParJourCetteSemaine()
        .fold<int>(0, (total, nombre) => total + nombre);

    final seances = historiqueSeances.seancesRecentes;
    final dernierExercice = seances.isEmpty
        ? 'Aucune séance terminée'
        : seances.first.nom ?? 'Exercice non renseigné';

    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          FutureBuilder<int>(
            future: _calories,
            builder: (context, resultat) {
              final String valeur;

              if (resultat.hasError) {
                valeur = 'Total indisponible';
              } else if (resultat.hasData) {
                valeur = '${resultat.data} kcal';
              } else {
                valeur = 'Chargement…';
              }

              return ListTile(
                leading: const Icon(Icons.restaurant_outlined),
                title: const Text('Calories saisies aujourd’hui'),
                subtitle: Text(valeur),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today_outlined),
            title: const Text('Séances de la semaine'),
            subtitle: Text('$nombreSeances'),
          ),
          ListTile(
            leading: const Icon(Icons.fitness_center),
            title: const Text('Dernier exercice terminé'),
            subtitle: Text(dernierExercice),
          ),
        ],
      ),
    );
  }
}