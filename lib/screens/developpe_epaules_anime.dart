import 'package:flutter/material.dart';

class DeveloppeEpaulesAnime extends StatefulWidget {
  const DeveloppeEpaulesAnime({super.key, required this.couleur});

  final Color couleur;

  @override
  State<DeveloppeEpaulesAnime> createState() => _DeveloppeEpaulesAnimeState();
}

class _DeveloppeEpaulesAnimeState extends State<DeveloppeEpaulesAnime>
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
            painter: _DessinDeveloppeEpaules(
              couleur: widget.couleur,
              progression: Curves.easeInOut.transform(_controleur.value),
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _basculerAnimation,
          icon: Icon(enCours ? Icons.pause : Icons.play_arrow),
          label: Text(enCours ? 'Pause' : 'Animer le développé'),
        ),
      ],
    );
  }
}

class _DessinDeveloppeEpaules extends CustomPainter {
  const _DessinDeveloppeEpaules({
    required this.couleur,
    required this.progression,
  });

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

    canvas.save();
    canvas.scale(size.width / 128, size.height / 96);
    segment(const Offset(28, 92), const Offset(100, 92), 1.5, couleur);

    for (final sens in [-1.0, 1.0]) {
      final hanche = Offset(64 + 6 * sens, 61);
      final genou = Offset(64 + 9 * sens, 74);
      final cheville = Offset(64 + 11 * sens, 87);

      segment(hanche, genou, 11, short);
      segment(genou, cheville, 7, peau);
      segment(cheville, cheville.translate(6 * sens, 2), 6, chaussures);
    }

    segment(const Offset(64, 32), const Offset(64, 43), 8, peau);

    final buste = Path()
      ..moveTo(50, 41)
      ..quadraticBezierTo(64, 35, 78, 41)
      ..quadraticBezierTo(81, 46, 73, 53)
      ..lineTo(72, 63)
      ..quadraticBezierTo(64, 66, 56, 63)
      ..lineTo(55, 53)
      ..quadraticBezierTo(47, 46, 50, 41)
      ..close();

    peinture.color = couleur;
    canvas.drawPath(buste, peinture);

    const tete = Offset(64, 29);
    cercle(tete, 8, peau);
    peinture.color = cheveux;
    canvas.drawArc(
      Rect.fromCircle(center: tete, radius: 8),
      3.14159,
      3.14159,
      false,
      peinture,
    );
    cercle(const Offset(61, 30), 0.9, cheveux);
    cercle(const Offset(67, 30), 0.9, cheveux);

    for (final sens in [-1.0, 1.0]) {
      final epaule = Offset(64 + 13 * sens, 44);
      final coude = Offset.lerp(
        Offset(64 + 29 * sens, 49),
        Offset(64 + 19 * sens, 28),
        progression,
      )!;
      final main = Offset.lerp(
        Offset(64 + 30 * sens, 32),
        Offset(64 + 20 * sens, 10),
        progression,
      )!;

      segment(epaule, coude, 10, peauOmbre);
      cercle(epaule, 5.5, peau);
      segment(coude, main, 6, peau);
      segment(main.translate(-8, 0), main.translate(8, 0), 3, short);
      for (final x in [-7.0, 7.0]) {
        segment(main.translate(x, -4), main.translate(x, 4), 4, short);
      }
      cercle(main, 2.8, peau);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DessinDeveloppeEpaules ancien) {
    return ancien.progression != progression || ancien.couleur != couleur;
  }
}