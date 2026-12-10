import 'package:flutter/material.dart';

import '../services/theme_fitness.dart';
import 'informations_personnelles_page.dart';
import 'profil_page.dart';
import 'statistiques_page.dart';

class ParametresPage extends StatelessWidget {
  const ParametresPage({
    super.key,
    required this.nom,
    required this.courriel,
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
    

    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text('À ta façon.', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 16),
              ValueListenableBuilder<ThemeMode>(
  valueListenable: modeThemeFitness,
  builder: (context, mode, child) {
    return SwitchListTile(
      secondary: const Icon(Icons.dark_mode_outlined),
      title: const Text('Mode sombre'),
      value: mode == ThemeMode.dark,
      onChanged: (actif) {
        modeThemeFitness.value =
            actif ? ThemeMode.dark : ThemeMode.light;
      },
    );
  },
),
              ListTile(
                
                title: const Text('Mon profil'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _ouvrir(
                  context,
                  ProfilPage(nom: nom, courriel: courriel),
                ),
              ),
              ListTile(
                title: const Text('Informations personnelles'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _ouvrir(
                  context,
                  InformationsPersonnellesPage(
                    nom: nom,
                    courriel: courriel,
                  ),
                ),
              ),
              ListTile(
                title: const Text('Consulter mes statistiques'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _ouvrir(context, const StatistiquesPage()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}