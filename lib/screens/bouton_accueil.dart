import 'package:flutter/material.dart';

class BoutonAccueil extends StatelessWidget {
  const BoutonAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: AppBarTheme.of(context).foregroundColor ??
            Theme.of(context).colorScheme.onSurface,
      ),
      icon: const Icon(Icons.home_outlined),
      label: const Text('Accueil'),
      onPressed: () {
        Navigator.popUntil(context, (route) => route.isFirst);
      },
    );
  }
}