import 'package:flutter/material.dart';

import 'exercice_page.dart';
import 'parametres_page.dart';
import 'profil_page.dart';
import 'programmes_page.dart';
import 'statistiques_page.dart';

class AccueilPage extends StatelessWidget {
 const AccueilPage({
  super.key,
  this.nom = 'Walid Dahmane',
  this.courriel = 'walid@yahoo.com',
});

final String nom;
final String courriel;

  void _ouvrir(BuildContext context, Widget page) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;
    final profil = ProfilPage(nom: nom, courriel: courriel);
    final prenom = nom.trim().split(RegExp(r'\s+')).first;

    final raccourcis = <(String, Widget)>[
      ('Entraînements', const ExercicePage()),
      ('Mes programmes', const ProgrammesPage()),
      ('Statistiques', const StatistiquesPage()),
      ('Paramètres', ParametresPage(nom: nom, courriel: courriel)),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: couleurs.surface,
        foregroundColor: couleurs.onSurface,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Mon profil',
            onPressed: () => _ouvrir(context, profil),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              const ListTile(title: Text('Où veux-tu aller ?')),
              ListTile(
                title: const Text('Accueil'),
                onTap: () => Navigator.pop(context),
              ),
              for (final (titre, page) in raccourcis)
                ListTile(
                  title: Text(titre),
                  onTap: () {
                    Navigator.pop(context);
                    _ouvrir(context, page);
                  },
                ),
              ListTile(
                title: const Text('Mon profil'),
                onTap: () {
                  Navigator.pop(context);
                  _ouvrir(context, profil);
                },
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'UN PEU PLUS FORT, CHAQUE JOUR',
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: 16),
              Text(
                'Bonjour $prenom !',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text('Prêt pour l’entraînement ?'),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: couleurs.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TON RENDEZ-VOUS AVEC TOI',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: couleurs.primaryContainer,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Une séance.\nUn pas de plus.',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: couleurs.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Garde le cap, à ton rythme.',
                      style: TextStyle(color: couleurs.onPrimary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 96,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final (titre, page) in raccourcis)
                    Card(
                      margin: EdgeInsets.zero,
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _ouvrir(context, page),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              titre,
                              style: theme.textTheme.titleSmall,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}