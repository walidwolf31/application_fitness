import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key, required this.raccourcis});

  final List<(String, Widget)> raccourcis;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Où veux-tu aller ?',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Accueil'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pop(context),
              ),
              for (final (titre, page) in raccourcis)
                ListTile(
                  title: Text(titre),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pop(context, page),
                ),
            ],
          ),
        ),
      ),
    );
  }
}