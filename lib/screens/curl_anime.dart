import 'dart:math' as math;

import 'package:flutter/material.dart';

class CurlAnime extends StatefulWidget {
  const CurlAnime({super.key, required this.couleur});

  final Color couleur;

  @override
  State<CurlAnime> createState() => _CurlAnimeState();
}

class _CurlAnimeState extends State<CurlAnime>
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
            painter: _DessinCurl(
              couleur: widget.couleur,
              progression: Curves.easeInOut.transform(_controleur.value),
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _basculerAnimation,
          icon: Icon(enCours ? Icons.pause : Icons.play_arrow),
          label: Text(enCours ? 'Pause' : 'Animer le curl'),
        ),
      ],
    );
  }
}

class _DessinCurl extends CustomPainter {
  const _DessinCurl({required this.couleur, required this.progression});

  final Color couleur;
  final double progression;

  @override
  void paint(Canvas canvas, Size size) {
    const peau = Color(0xFFCB8863);
    const peauOmbre = Color(0xFFA7694D);
    const short = Color(0xFF26384B);
    const chaussures = Color(0xFFBEF264);
    const cheveux = Color(0xFF282220);
    final peinture = Paint()..strokeCap = StrokeCap.round;

    void segment(Offset debut, Offset fin, double largeur, Color teinte) {
      peinture
        ..color = teinte
        ..strokeWidth = largeur;
      canvas.drawLine(debut, fin, peinture);
    }

    void cercle(Offset centre, double rayon, Color teinte) {
      peinture.color = teinte;
      canvas.drawCircle(centre, rayon, peinture);
    }

    void dessinerBras(double sens) {
      final epaule = Offset(64 + 13 * sens, 31);
      final coude = Offset(64 + 17 * sens, 49);
      final angle = 1.30 - 2.55 * progression;

      // La main tourne autour du coude à distance constante.
      final main = Offset(
        coude.dx + math.cos(angle) * 17 * sens,
        coude.dy + math.sin(angle) * 17,
      );

      segment(epaule, coude, 10, peauOmbre);
      cercle(epaule, 5.5, peau);
      segment(coude, main, 6, peau);
      segment(main.translate(-8, 0), main.translate(8, 0), 3, short);
      for (final x in [-7.0, 7.0]) {
        segment(main.translate(x, -4), main.translate(x, 4), 4, short);
      }
      cercle(main, 2.8, peau);
    }

    canvas.save();
    canvas.scale(size.width / 128, size.height / 96);

    segment(const Offset(28, 92), const Offset(100, 92), 1.5, couleur);

    for (final sens in [-1.0, 1.0]) {
      final hanche = Offset(64 + 6 * sens, 55);
      final genou = Offset(64 + 9 * sens, 72);
      final cheville = Offset(64 + 10 * sens, 87);
      segment(hanche, genou, 11, short);
      segment(genou, cheville, 7, peau);
      segment(cheville, cheville.translate(6 * sens, 2), 6, chaussures);
    }

    segment(const Offset(64, 19), const Offset(64, 29), 8, peau);

    final debardeur = Path()
      ..moveTo(50, 28)
      ..quadraticBezierTo(64, 22, 78, 28)
      ..quadraticBezierTo(80, 34, 73, 43)
      ..lineTo(72, 56)
      ..quadraticBezierTo(64, 59, 56, 56)
      ..lineTo(55, 43)
      ..quadraticBezierTo(48, 34, 50, 28)
      ..close();
    peinture.color = couleur;
    canvas.drawPath(debardeur, peinture);

    const tete = Offset(64, 15);
    cercle(tete, 8, peau);
    peinture.color = cheveux;
    canvas.drawArc(
      Rect.fromCircle(center: tete, radius: 8),
      math.pi,
      math.pi,
      false,
      peinture,
    );
    cercle(const Offset(61, 16), 0.9, cheveux);
    cercle(const Offset(67, 16), 0.9, cheveux);

    dessinerBras(-1);
    dessinerBras(1);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DessinCurl ancien) {
    return ancien.progression != progression || ancien.couleur != couleur;
  }
}