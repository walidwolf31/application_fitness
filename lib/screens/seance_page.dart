import 'dart:async';

import 'package:flutter/material.dart';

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

  void _basculerPause() {
    setState(() {
      if (_chronometre.isRunning) {
        _chronometre.stop();
        _minuteur?.cancel();
      } else {
        _demarrerChronometre();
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
    final duree = _chronometre.elapsed;
    final minutes = duree.inMinutes.toString().padLeft(2, '0');
    final secondes = (duree.inSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(title: const Text('Séance en cours')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.nomExercice,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(
              '$minutes:$secondes',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _basculerPause,
              child: Text(_chronometre.isRunning ? 'Pause' : 'Reprendre'),
            ),
          ],
        ),
      ),
    );
  }
}