import 'package:flutter/material.dart';

import 'interrupteur_theme.dart';
import 'entrainements_page.dart';
import 'menu_page.dart';
import 'nutrition_page.dart';
import 'parametres_page.dart';
import 'profil_page.dart';
import 'programmes_page.dart';
import 'statistiques_page.dart';
import 'tableau_de_bord_accueil.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({
    super.key,
    this.nom = 'Walid Dahmane',
    this.courriel = 'walid@yahoo.com',
  });

  final String nom;
  final String courriel;

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  int _versionTableau = 0;

  Future<void> _ouvrir(Widget page) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(builder: (_) => page),
    );

    if (!mounted) return;
    setState(() => _versionTableau++);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;
    final prenom = widget.nom.trim().split(RegExp(r'\s+')).first;
    final profil = ProfilPage(nom: widget.nom, courriel: widget.courriel);

    final raccourcis = <(String, Widget, IconData)>[
      ('Entraînements', const EntrainementsPage(), Icons.fitness_center),
      ('Mes programmes', const ProgrammesPage(), Icons.assignment_outlined),
      ('Statistiques', const StatistiquesPage(), Icons.bar_chart),
      ('Nutrition', const NutritionPage(), Icons.restaurant_outlined),
      (
        'Paramètres',
        ParametresPage(nom: widget.nom, courriel: widget.courriel),
        Icons.settings_outlined,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: couleurs.surface,
        foregroundColor: couleurs.onSurface,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Ouvrir le menu',
          onPressed: () async {
            final page = await Navigator.push<Widget>(
              context,
              MaterialPageRoute<Widget>(
                builder: (_) => MenuPage(
                  raccourcis: [
                    for (final (titre, page, _) in raccourcis) (titre, page),
                    ('Mon profil', profil),
                  ],
                ),
              ),
            );

            if (!mounted || page == null) return;
            await _ouvrir(page);
          },
        ),
        actions: [
          const InterrupteurTheme(compact: true),
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Mon profil',
            onPressed: () => _ouvrir(profil),
          ),
        ],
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
              const SizedBox(height: 12),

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
              Text('Tableau de bord', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              TableauDeBordAccueil(key: ValueKey(_versionTableau)),
              const SizedBox(height: 24),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 96,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final (titre, page, icone) in raccourcis)
                    Card(
  margin: EdgeInsets.zero,
  elevation: 0,
  color: couleurs.surfaceContainerHigh,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(24),
    side: BorderSide(
      color: couleurs.primary.withAlpha(150),
      width: 2,
    ),
  ),
  clipBehavior: Clip.antiAlias,
  child: InkWell(
    hoverColor: couleurs.primary.withAlpha(28),
    splashColor: couleurs.primary.withAlpha(48),
    onTap: () => _ouvrir(page),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(icone, size: 22, color: couleurs.primary),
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}