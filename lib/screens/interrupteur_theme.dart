import 'package:flutter/material.dart';

import '../services/theme_fitness.dart';

class InterrupteurTheme extends StatelessWidget {
  const InterrupteurTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: modeThemeFitness,
      builder: (context, mode, child) {
        return Card(
          margin: EdgeInsets.zero,
          child: SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Mode sombre'),
            value: mode == ThemeMode.dark,
            onChanged: (actif) {
              modeThemeFitness.value =
                  actif ? ThemeMode.dark : ThemeMode.light;
            },
          ),
        );
      },
    );
  }
}