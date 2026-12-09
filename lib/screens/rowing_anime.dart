import 'package:flutter/material.dart';

class RowingAnime extends StatefulWidget {
  const RowingAnime({super.key, required this.couleur});

  final Color couleur;

  @override
  State<RowingAnime> createState() => _RowingAnimeState();
}

class _RowingAnimeState extends State<RowingAnime>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controleur = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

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
            painter: _DessinRowing(
              couleur: widget.couleur,
              progression: Curves.easeInOut.transform(_controleur.value),
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _basculerAnimation,
          icon: Icon(enCours ? Icons.pause : Icons.play_arrow),
          label: Text(enCours ? 'Pause' : 'Animer le rowing'),
        ),
      ],
    );
  }
}

class _DessinRowing extends CustomPainter {
  const _DessinRowing({required this.couleur, required this.progression});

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

    void haltere(Offset main) {
      segment(main.translate(-9, 0), main.translate(9, 0), 3, short);
      for (final x in [-7.0, 7.0]) {
        segment(main.translate(x, -5), main.translate(x, 5), 5, short);
      }
    }

    const epaule = Offset(78, 35);
    const hanche = Offset(44, 52);
    const tete = Offset(94, 24);
    final coude = Offset.lerp(
      const Offset(79, 55),
      const Offset(53, 37),
      progression,
    )!;
    final main = Offset.lerp(
      const Offset(80, 76),
      const Offset(62, 56),
      progression,
    )!;

    canvas.save();
    canvas.scale(size.width / 128, size.height / 96);
    segment(const Offset(20, 90), const Offset(114, 90), 1.5, couleur);

    // Jambe et bras à l’arrière.
    segment(hanche, const Offset(51, 67), 11, short);
    segment(const Offset(51, 67), const Offset(42, 85), 7, peauOmbre);
    segment(const Offset(42, 86), const Offset(51, 86), 6, chaussures);
    segment(epaule.translate(-5, -3), coude.translate(-5, -3), 8, peauOmbre);
    segment(coude.translate(-5, -3), main.translate(-7, -3), 6, peauOmbre);
    haltere(main.translate(-7, -3));

    // Jambe avant et débardeur.
    segment(hanche, const Offset(63, 68), 13, short);
    segment(const Offset(63, 68), const Offset(56, 85), 8, peau);
    segment(const Offset(56, 86), const Offset(66, 86), 6, chaussures);

    final buste = Path()
      ..moveTo(40, 47)
      ..quadraticBezierTo(60, 30, 76, 27)
      ..quadraticBezierTo(88, 28, 86, 38)
      ..quadraticBezierTo(71, 49, 48, 58)
      ..close();
    peinture.color = couleur;
    canvas.drawPath(buste, peinture);

    // Visage et bras au premier plan.
    segment(epaule, tete.translate(-5, 4), 7, peau);
    cercle(tete, 8, peau);
    peinture.color = cheveux;
    canvas.drawArc(
      Rect.fromCircle(center: tete, radius: 8),
      3.14,
      3.14,
      false,
      peinture,
    );
    cercle(tete.translate(4, 1), 1, cheveux);

    cercle(epaule, 6, peau);
    segment(epaule, coude, 10, peau);
    segment(coude, main, 6, peau);
    haltere(main);
    cercle(main, 3, peau);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DessinRowing ancien) {
    return ancien.progression != progression || ancien.couleur != couleur;
  }
}