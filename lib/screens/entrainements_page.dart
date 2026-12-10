import 'package:flutter/material.dart';

import 'exercices_animes.dart';
import 'exercice_page.dart';
import '../services/catalogue_exercices.dart';

class EntrainementsPage extends StatefulWidget {
  const EntrainementsPage({super.key});

  @override
  State<EntrainementsPage> createState() => _EntrainementsPageState();
}

class _EntrainementsPageState extends State<EntrainementsPage> {
  String? _groupeSelectionne;



  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final groupes = catalogueExercices.map((exercice) => exercice.groupe).toSet();
    final exercicesVisibles = catalogueExercices.where(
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
                    leading: MiniatureExercice(nom: exercice.nom),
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
