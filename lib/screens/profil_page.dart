import 'package:flutter/material.dart';

import 'informations_personnelles_page.dart';
import 'statistiques_page.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({
    super.key,
    required this.nom,
    required this.courriel,
  });

  final String nom;
  final String courriel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon profil'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Icon(Icons.person_outline, size: 48),
              ),
              const SizedBox(height: 16),
              Text(nom, style: theme.textTheme.headlineMedium),
              Text(courriel),
              const SizedBox(height: 24),
              ListTile(
                title: const Text('Informations personnelles'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => InformationsPersonnellesPage(
                      nom: nom,
                      courriel: courriel,
                    ),
                  ),
                ),
              ),
              ListTile(
                title: const Text('Mes statistiques'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const StatistiquesPage(),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Se déconnecter'),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil<void>(
                    context,
                    '/connexion',
                    (_) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}