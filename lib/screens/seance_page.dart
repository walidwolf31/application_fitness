import 'dart:async';

import 'package:flutter/material.dart';

import '../services/historique_seances.dart';
import 'recuperation_page.dart';
import 'seance_terminee_page.dart';

class SeancePage extends StatefulWidget {
  const SeancePage({
    super.key,
    required this.nomExercice,
    this.etapeProgramme,
  });

  final String nomExercice;
  final EtapeProgramme? etapeProgramme;

  @override
  State<SeancePage> createState() => _SeancePageState();
}

class _SeancePageState extends State<SeancePage> {
  final Stopwatch _chronometre = Stopwatch();
  Timer? _minuteur;
  bool _terminee = false;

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
      MaterialPageRoute<void>(builder: (_) => const RecuperationPage()),
    );
  }

  void _terminerSeance() {
    if (_terminee) return;
    _terminee = true;
    _arreterChronometre();

    final nomExercice = widget.nomExercice;
    final etape = widget.etapeProgramme;
    final duree = _chronometre.elapsed;

    historiqueSeances.ajouter(duree, nom: nomExercice);

    Navigator.pushReplacement<void, void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => SeanceTermineePage(
          nomExercice: nomExercice,
          duree: duree,
          etapeProgramme: etape,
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
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;
    final duree = _chronometre.elapsed;
    final minutes = duree.inMinutes.toString().padLeft(2, '0');
    final secondes = (duree.inSeconds % 60).toString().padLeft(2, '0');
    final estEnCours = _chronometre.isRunning;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Séance en cours'),
        backgroundColor: couleurs.surface,
        foregroundColor: couleurs.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Reste concentré.',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text('${widget.nomExercice} · 12 répétitions'),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: couleurs.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.fitness_center,
                      size: 40,
                      color: couleurs.primaryContainer,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$minutes:$secondes',
                      style: theme.textTheme.displayMedium?.copyWith(
                        color: couleurs.onPrimary,
                      ),
                    ),
                    Text(
                      estEnCours ? 'Temps d’entraînement' : 'En pause',
                      style: TextStyle(color: couleurs.onPrimary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: _basculerPause,
                child: Text(estEnCours ? 'Pause' : 'Reprendre'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _ouvrirRecuperation,
                child: const Text('Repos · 60 secondes'),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _terminerSeance,
                child: const Text('Terminer la séance'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour à l’exercice'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
