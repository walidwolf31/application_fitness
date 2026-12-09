import 'package:flutter/material.dart';

import 'seance_page.dart';

class ExercicePage extends StatelessWidget {
  const ExercicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice'),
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
                'PRISE DE MASSE · BAS DU CORPS',
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              Text('Squat', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              const Text('Un mouvement essentiel pour les jambes.'),
              const SizedBox(height: 20),
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: couleurs.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: CustomPaint(
                    size: const Size(128, 112),
                    painter: _IllustrationSquat(couleurs.primary),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(child: _IndicateurExercice(texte: '3 séries')),
                  SizedBox(width: 12),
                  Expanded(
                    child: _IndicateurExercice(texte: '12 répétitions'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text('Repos · 60 secondes'),
              const SizedBox(height: 16),
              Text('Consignes', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              const Text('1. Place tes pieds à la largeur des épaules.'),
              const Text('2. Plie les genoux et recule les hanches.'),
              const Text('3. Redresse-toi en poussant dans tes pieds.'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const SeancePage(nomExercice: 'Squat'),
                  ),
                ),
                child: const Text('Démarrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IndicateurExercice extends StatelessWidget {
  const _IndicateurExercice({required this.texte});

  final String texte;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(texte, textAlign: TextAlign.center),
      ),
    );
  }
}

class _IllustrationSquat extends CustomPainter {
  const _IllustrationSquat(this.couleur);

  final Color couleur;

  @override
  void paint(Canvas canvas, Size size) {
    final trait = Paint()
      ..color = couleur
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.save();
    canvas.scale(size.width / 128, size.height / 112);

    canvas.drawCircle(const Offset(64, 22), 9, trait);
    canvas.drawLine(const Offset(24, 39), const Offset(104, 39), trait);

    for (final x in [28.0, 35.0, 93.0, 100.0]) {
      canvas.drawLine(Offset(x, 31), Offset(x, 47), trait);
    }

    final corps = Path()
      ..moveTo(64, 31)
      ..lineTo(64, 66)
      ..lineTo(43, 79)
      ..lineTo(48, 96)
      ..lineTo(35, 96)
      ..moveTo(64, 66)
      ..lineTo(85, 79)
      ..lineTo(80, 96)
      ..lineTo(93, 96)
      ..moveTo(64, 46)
      ..lineTo(46, 39)
      ..moveTo(64, 46)
      ..lineTo(82, 39);

    canvas.drawPath(corps, trait);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _IllustrationSquat ancien) {
    return ancien.couleur != couleur;
  }
}