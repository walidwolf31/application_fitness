import 'package:flutter/material.dart';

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
    const nom = 'Walid Dahmane';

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