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
  final List<SerieEffectuee> _series = [];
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

  Future<void> _ajouterSerie() async {
    final serie = await showDialog<SerieEffectuee>(
      context: context,
      builder: (_) => const _FormulaireSerie(),
    );

    if (!mounted || serie == null) return;
    setState(() => _series.add(serie));
  }

    Future<void> _terminerSeance() async {
    if (_terminee) return;

    setState(() {
      _terminee = true;
      _arreterChronometre();
    });

    final nomExercice = widget.nomExercice;
    final etape = widget.etapeProgramme;
    final duree = _chronometre.elapsed;

    try {
      await historiqueSeances.ajouter(
        duree,
        nom: nomExercice,
        series: _series,
      );
    } catch (_) {
      if (!mounted) return;

      setState(() => _terminee = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La séance n’a pas été sauvegardée. Réessaie.'),
        ),
      );
      return;
    }

    if (!mounted) return;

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
              OutlinedButton.icon(
                onPressed: _ajouterSerie,
                icon: const Icon(Icons.add),
                label: const Text('Ajouter une série'),
              ),
              for (final (index, serie) in _series.indexed)
                ListTile(
                  title: Text('Série ${index + 1}'),
                  subtitle: Text(
                    '${serie.repetitions} répétitions'
                    '${serie.chargeKg == null ? '' : ' à ${serie.chargeKg} kg'}',
                  ),
                ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _terminee ? null : _terminerSeance,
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

class _FormulaireSerie extends StatefulWidget {
  const _FormulaireSerie();

  @override
  State<_FormulaireSerie> createState() => _FormulaireSerieState();
}

class _FormulaireSerieState extends State<_FormulaireSerie> {
  final _formulaire = GlobalKey<FormState>();
  final _repetitions = TextEditingController();
  final _charge = TextEditingController();

  double? _lireCharge(String texte) {
    return double.tryParse(texte.trim().replaceAll(',', '.'));
  }

  @override
  void dispose() {
    _repetitions.dispose();
    _charge.dispose();
    super.dispose();
  }

  void _enregistrer() {
    if (!_formulaire.currentState!.validate()) return;

    Navigator.pop<SerieEffectuee>(
      context,
      (
        repetitions: int.parse(_repetitions.text.trim()),
        chargeKg: _lireCharge(_charge.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter une série'),
      scrollable: true,
      content: Form(
        key: _formulaire,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _repetitions,
              autofocus: true,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Répétitions'),
              validator: (texte) {
                final nombre = int.tryParse((texte ?? '').trim());
                return nombre == null || nombre < 1
                    ? 'Entre au moins une répétition.'
                    : null;
              },
            ),
            TextFormField(
              controller: _charge,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Charge en kg (facultative)',
              ),
              validator: (texte) {
                final saisie = (texte ?? '').trim();
                if (saisie.isEmpty) return null;

                final charge = _lireCharge(saisie);
                return charge == null || !charge.isFinite || charge < 0
                    ? 'Entre une charge valide.'
                    : null;
              },
              onFieldSubmitted: (_) => _enregistrer(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: _enregistrer,
          child: const Text('Enregistrer la série'),
        ),
      ],
    );
  }
}