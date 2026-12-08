import 'package:flutter/material.dart';

class ProgrammesPage extends StatelessWidget {
  const ProgrammesPage({super.key});

  static const programmes = [
    'Haut du corps',
    'Bas du corps',
    'Cardio',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Programmes')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: programmes.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.fitness_center),
              title: Text(programmes[index]),
            ),
          );
        },
      ),
    );
  }
}