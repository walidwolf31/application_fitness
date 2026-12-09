import 'package:flutter/material.dart';

import 'screens/fond_vegeta.dart';
import 'screens/demarrage_page.dart';
import 'screens/connexion_page.dart';

void main() {
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    const bleuPetrole = Color(0xFF142D35);
    const vertClair = Color(0xFFBEF264);
    const fondClair = Color(0xFFF4F6F2);

    final couleurs = ColorScheme.fromSeed(seedColor: bleuPetrole).copyWith(
      primary: bleuPetrole,
      onPrimary: Colors.white,
      primaryContainer: vertClair,
      onPrimaryContainer: bleuPetrole,
      surface: fondClair,
      onSurface: bleuPetrole,
    );

    return MaterialApp(
      title: 'Fitness',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: couleurs,
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: bleuPetrole,
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: vertClair,
          foregroundColor: bleuPetrole,
        ),
      ),
      builder: (context, child) {
        return ColoredBox(
          color: fondClair,
          child: FondVegeta(child: child ?? const SizedBox.shrink()),
        );
      },
      home: const DemarragePage(),
      routes: {'/connexion': (_) => const ConnexionPage()},
    );
  }
}
