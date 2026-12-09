import 'package:flutter/material.dart';

class InformationsPersonnellesPage extends StatelessWidget {
  const InformationsPersonnellesPage({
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
        title: const Text('Informations personnelles'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text('Ton profil.', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 24),
              ListTile(
                title: const Text('Nom'),
                subtitle: Text(nom),
              ),
              ListTile(
                title: const Text('Courriel'),
                subtitle: SelectableText(courriel),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour au profil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}