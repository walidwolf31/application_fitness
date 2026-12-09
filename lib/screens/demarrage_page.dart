import 'package:flutter/material.dart';

import 'connexion_page.dart';

class DemarragePage extends StatelessWidget {
  const DemarragePage({super.key});

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: couleurs.primary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.fitness_center,
                    size: 72,
                    color: couleurs.primaryContainer,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Fitness',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: couleurs.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Ton rythme. Ta progression.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: couleurs.onPrimary),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: couleurs.surface,
                      foregroundColor: couleurs.primary,
                      minimumSize: const Size(0, 52),
                      alignment: Alignment.centerLeft,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement<void, void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const ConnexionPage(),
                        ),
                      );
                    },
                    child: const Text('Commencer →'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}