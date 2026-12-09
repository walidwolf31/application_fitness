import 'package:flutter/material.dart';

class PompesAnimees extends StatefulWidget {
  const PompesAnimees({super.key, required this.couleur});

  final Color couleur;

  @override
  State<PompesAnimees> createState() => _PompesAnimeesState();
}

class _PompesAnimeesState extends State<PompesAnimees>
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
    final enCours = _controleur.isAnimating;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _controleur,
          builder: (context, child) => CustomPaint(
            size: const Size(128, 96),
            painter: _DessinPompes(
              couleur: widget.couleur,
              progression: Curves.easeInOut.transform(_controleur.value),
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _basculerAnimation,
          icon: Icon(enCours ? Icons.pause : Icons.play_arrow),
          label: Text(enCours ? 'Pause' : 'Animer les pompes'),
        ),
      ],
    );
  }
}

class _DessinPompes extends CustomPainter {
  const _DessinPompes({required this.couleur, required this.progression});

  final Color couleur;
  final double progression;

  @override
  void paint(Canvas canvas, Size size) {
    final trait = Paint()
      ..color = couleur
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    Offset position(Offset haute, Offset basse) {
      return Offset.lerp(haute, basse, progression)!;
    }

    const pied = Offset(20, 84);
    const main = Offset(92, 88);
    final epaule = position(const Offset(86, 39), const Offset(92, 70));
    final coude = position(const Offset(89, 63), const Offset(74, 76));
    final tete = epaule.translate(16, -6);
    final hanche = Offset.lerp(pied, epaule, 0.52)!;

    canvas.drawLine(pied, hanche, trait);
    canvas.drawLine(hanche, epaule, trait);
    canvas.drawLine(epaule, tete.translate(-7, 3), trait);
    canvas.drawCircle(tete, 7, trait);
    canvas.drawLine(epaule, coude, trait);
    canvas.drawLine(coude, main, trait);
    canvas.drawLine(pied, const Offset(20, 88), trait);
    canvas.drawLine(const Offset(12, 89), const Offset(116, 89), trait);
  }

  @override
  bool shouldRepaint(covariant _DessinPompes ancien) {
    return ancien.progression != progression || ancien.couleur != couleur;
  }
}