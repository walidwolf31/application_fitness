import 'package:flutter/material.dart';

import 'screens/programmes_page.dart';

void main() {
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness',
      home: const ProgrammesPage(),
    );
  }
}