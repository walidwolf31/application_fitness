import 'dart:async';

import 'package:flutter/material.dart';

class RecuperationPage extends StatefulWidget {
  const RecuperationPage({super.key});

  @override
  State<RecuperationPage> createState() => _RecuperationPageState();
}

class _RecuperationPageState extends State<RecuperationPage> {
  static const _dureeRepos = Duration(seconds: 60);
  final Stopwatch _chronometre = Stopwatch();
  Timer? _minuteur;
  int _secondesRestantes = _dureeRepos.inSeconds;

  @override
  void initState() {
    super.initState();
    _chronometre.start();

    _minuteur = Timer.periodic(const Duration(milliseconds: 200), (minuteur) {
      final secondes = _dureeRepos.inSeconds - _chronometre.elapsed.inSeconds;

      if (secondes == _secondesRestantes) return;

      setState(() {
        _secondesRestantes = secondes > 0 ? secondes : 0;
      });

      if (_secondesRestantes == 0) {
        minuteur.cancel();
        _chronometre.stop();
      }
    });
  }

  @override
  void dispose() {
    _minuteur?.cancel();
    _chronometre.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reposTermine = _secondesRestantes == 0;
    final minutes = (_secondesRestantes ~/ 60).toString().padLeft(2, '0');
    final secondes = (_secondesRestantes % 60).toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(title: const Text('Récupération')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(reposTermine ? 'Repos terminé' : 'Temps de repos'),
            const SizedBox(height: 16),
            Text(
              '$minutes:$secondes',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Retour à la séance'),
            ),
          ],
        ),
      ),
    );
  }
}