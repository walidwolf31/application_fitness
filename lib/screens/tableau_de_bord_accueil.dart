import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/historique_seances.dart';

class TableauDeBordAccueil extends StatefulWidget {
  const TableauDeBordAccueil({super.key});

  @override
  State<TableauDeBordAccueil> createState() => _TableauDeBordAccueilState();
}

class _TableauDeBordAccueilState extends State<TableauDeBordAccueil> {
  Stream<int>? _calories;

  @override
  void initState() {
    super.initState();

    final utilisateur = FirebaseAuth.instance.currentUser;
    if (utilisateur == null) return;

    final date = DateTime.now();
    final jour = '${date.year}-${date.month}-${date.day}';

    _calories = FirebaseFirestore.instance
        .collection('utilisateurs')
        .doc(utilisateur.uid)
        .collection('repas')
        .where('jour', isEqualTo: jour)
        .snapshots()
        .map((resultat) {
          var total = 0;

          for (final document in resultat.docs) {
            final donnees = document.data();
            final nom = donnees['nom'];
            final calories = donnees['calories'];

            if (nom is String && calories is int) {
              total += calories;
            }
          }

          return total;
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
          StreamBuilder<int>(
            stream: _calories,
            builder: (context, resultat) {
              final String valeur;

              if (_calories == null) {
                valeur = 'Connecte-toi pour voir ton total.';
              } else if (resultat.hasError) {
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