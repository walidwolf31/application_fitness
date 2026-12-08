import 'dart:async';

import 'package:flutter/material.dart';

import '../services/historique_seances.dart';
import 'recuperation_page.dart';
import 'seance_terminee_page.dart';

class SeancePage extends StatefulWidget {
  const SeancePage({super.key, required this.nomExercice});

  final String nomExercice;

  @override
  State<SeancePage> createState() => _SeancePageState();
}

class _SeancePageState extends State<SeancePage> {
  final Stopwatch _chronometre = Stopwatch();
  Timer? _minuteur;

  @override
  void initState() {
    super.initState();
    _demarrerChronometre();
  }

  void _demarrerChronometre() {
    _chronometre.start();
    _minuteur = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {});
    });
  }

  void _arreterChronometre() {
    _minuteur?.cancel();
    _chronometre.stop();
  }

  void _basculerPause() {
    setState(() {
      if (_chronometre.isRunning) {
        _arreterChronometre();
      } else {
        _demarrerChronometre();
      }
    });
  }

  void _ouvrirRecuperation() {
    setState(_arreterChronometre);

    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const RecuperationPage(),
      ),
    );
  }

  void _terminerSeance() {
    _arreterChronometre();
    final nomExercice = widget.nomExercice;
    final duree = _chronometre.elapsed;

    historiqueSeances.ajouter(duree);

    Navigator.pushReplacement<void, void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => SeanceTermineePage(
          nomExercice: nomExercice,
          duree: duree,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _arreterChronometre();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duree = _chronometre.elapsed;
    final minutes = duree.inMinutes.toString().padLeft(2, '0');
    final secondes = (duree.inSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(title: const Text('Séance en cours')),
      body: Center(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              widget.nomExercice,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(
              '$minutes:$secondes',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _basculerPause,
              child: Text(_chronometre.isRunning ? 'Pause' : 'Reprendre'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _ouvrirRecuperation,
              child: const Text('Prendre une pause'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _terminerSeance,
              child: const Text('Terminer la séance'),
            ),
          ],
        ),
      ),
    );
  }
}