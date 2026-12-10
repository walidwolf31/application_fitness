import 'package:flutter/material.dart';

import 'nutrition_page.dart';
import 'fond_gym.dart';
import 'entrainements_page.dart';
import 'parametres_page.dart';
import 'profil_page.dart';
import 'programmes_page.dart';
import 'statistiques_page.dart';
import 'menu_page.dart';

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
const icones = <String, IconData>{
  'Entraînements': Icons.fitness_center,
  'Mes programmes': Icons.assignment_outlined,
  'Statistiques': Icons.bar_chart,
  'Nutrition': Icons.restaurant_outlined,
  'Paramètres': Icons.settings_outlined,
};
    final raccourcis = <(String, Widget)>[
      ('Entraînements', const EntrainementsPage()),
      ('Mes programmes', const ProgrammesPage()),
      ('Statistiques', const StatistiquesPage()),
      ('Nutrition', const NutritionPage()),
      ('Paramètres', ParametresPage(nom: nom, courriel: courriel)),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        leading: IconButton(
  icon: const Icon(Icons.menu),
  tooltip: 'Ouvrir le menu',
  onPressed: () async {
    final page = await Navigator.push<Widget>(
      context,
      MaterialPageRoute<Widget>(
        builder: (_) => MenuPage(
          raccourcis: [...raccourcis, ('Mon profil', profil)],
        ),
      ),
    );

    if (!context.mounted || page == null) return;
    _ouvrir(context, page);
  },
),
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
      
    
      body: FondGym(
  child: Center(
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
                            child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Icon(
      icones[titre] ?? Icons.chevron_right,
      size: 22,
      color: couleurs.primary,
    ),
    const SizedBox(height: 4),
    Flexible(
      child: Text(
        titre,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.titleSmall,
      ),
    ),
  ],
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
      ),
    );
  }
}