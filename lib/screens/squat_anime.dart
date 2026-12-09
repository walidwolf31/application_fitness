import 'package:flutter/material.dart';

class SquatAnime extends StatefulWidget {
  const SquatAnime({super.key, required this.couleur});

  final Color couleur;

  @override
  State<SquatAnime> createState() => _SquatAnimeState();
}

class _SquatAnimeState extends State<SquatAnime>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controleur;

  @override
  void initState() {
    super.initState();
    _controleur = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  void _basculerAnimation() {
    setState(() {
      if (_controleur.isAnimating) {
        _controleur.stop();
      } else {
        _controleur.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _controleur.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _controleur,
          builder: (context, child) {
            return CustomPaint(
              size: const Size(128, 96),
              painter: _DessinSquat(
                couleur: widget.couleur,
                progression: Curves.easeInOut.transform(_controleur.value),
              ),
            );
          },
        ),
        TextButton.icon(
          onPressed: _basculerAnimation,
          icon: Icon(
            _controleur.isAnimating ? Icons.pause : Icons.play_arrow,
          ),
          label: Text(
            _controleur.isAnimating ? 'Pause' : 'Animer le squat',
          ),
        ),
      ],
    );
  }
}

class _DessinSquat extends CustomPainter {
  const _DessinSquat({
    required this.couleur,
    required this.progression,
  });

  final Color couleur;
  final double progression;

  @override
  void paint(Canvas canvas, Size size) {
    final trait = Paint()
      ..color = couleur
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    Offset position(Offset debout, Offset accroupi) {
      return Offset.lerp(debout, accroupi, progression)!;
    }

    final tete = position(const Offset(63, 16), const Offset(72, 38));
    final epaules = position(const Offset(63, 33), const Offset(65, 53));
    final hanches = position(const Offset(62, 56), const Offset(44, 70));
    final genouGauche = position(const Offset(55, 74), const Offset(58, 76));
    final genouDroit = position(const Offset(70, 74), const Offset(82, 74));
    const piedGauche = Offset(53, 91);
    const piedDroit = Offset(76, 91);

    canvas.drawCircle(tete, 8, trait);
    canvas.drawLine(tete.translate(0, 8), epaules, trait);
    canvas.drawLine(epaules, hanches, trait);
    canvas.drawLine(hanches, genouGauche, trait);
    canvas.drawLine(genouGauche, piedGauche, trait);
    canvas.drawLine(hanches, genouDroit, trait);
    canvas.drawLine(genouDroit, piedDroit, trait);

    canvas.drawLine(epaules.translate(-34, 0), epaules.translate(34, 0), trait);

    for (final x in [-30.0, -24.0, 24.0, 30.0]) {
      canvas.drawLine(
        epaules.translate(x, -7),
        epaules.translate(x, 7),
        trait,
      );
    }

    canvas.drawLine(const Offset(22, 92), const Offset(106, 92), trait);
  }

  @override
  bool shouldRepaint(covariant _DessinSquat ancien) {
    return ancien.progression != progression || ancien.couleur != couleur;
  }
}