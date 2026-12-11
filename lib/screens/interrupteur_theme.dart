import 'package:flutter/material.dart';

import '../services/theme_fitness.dart';

class InterrupteurTheme extends StatelessWidget {
  const InterrupteurTheme({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: modeThemeFitness,
      builder: (context, mode, child) {
        final actif = mode == ThemeMode.dark;

        void changerTheme(bool sombre) {
          modeThemeFitness.value =
              sombre ? ThemeMode.dark : ThemeMode.light;
        }

        if (compact) {
          return Tooltip(
            message: actif ? 'Activer le mode clair' : 'Activer le mode sombre',
            child: Switch(
              value: actif,
              onChanged: changerTheme,
            ),
          );
        }

        return Card(
          margin: EdgeInsets.zero,
          child: SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Mode sombre'),
            value: actif,
            onChanged: changerTheme,
          ),
        );
      },
    );
  }
}