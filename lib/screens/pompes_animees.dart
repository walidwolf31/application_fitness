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
    const peau = Color(0xFFCB8863);
    const peauOmbre = Color(0xFFA7694D);
    const short = Color(0xFF26384B);
    const chaussures = Color(0xFFBEF264);
    const cheveux = Color(0xFF282220);

    final peinture = Paint();

    void segment(Offset debut, Offset fin, double largeur, Color couleur) {
      peinture
        ..color = couleur
        ..strokeWidth = largeur
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(debut, fin, peinture);
    }

    void cercle(Offset centre, double rayon, Color couleur) {
      peinture.color = couleur;
      canvas.drawCircle(centre, rayon, peinture);
    }

    canvas.save();
    final echelle = size.width / 128 < size.height / 96
        ? size.width / 128
        : size.height / 96;
    canvas.translate(
      (size.width - 128 * echelle) / 2,
      (size.height - 96 * echelle) / 2,
    );
    canvas.scale(echelle);

    const pied = Offset(19, 83);
    const main = Offset(91, 84);
    final epaule = Offset.lerp(
      const Offset(83, 36),
      const Offset(91, 65),
      progression,
    )!;
    final coude = Offset.lerp(
      const Offset(85, 60),
      const Offset(72, 72),
      progression,
    )!;
    final hanche = Offset.lerp(pied, epaule, 0.49)!;
    final genou = Offset.lerp(pied, hanche, 0.55)!;
    final tete = epaule.translate(17, -5);

    peinture.color = const Color(0x18142D35);
    canvas.drawOval(
      const Rect.fromLTWH(9, 83, 108, 9),
      peinture,
    );
    segment(const Offset(9, 89), const Offset(118, 89), 1.5, couleur);

    // Bras et jambe à l’arrière.
    segment(epaule.translate(-3, -2), coude.translate(-4, -2), 9, peauOmbre);
    segment(coude.translate(-4, -2), main.translate(-5, 0), 6, peauOmbre);
    segment(hanche.translate(-2, -3), genou.translate(-3, -1), 9, short);
    segment(genou.translate(-3, -1), pied.translate(-3, 0), 5, peauOmbre);

    // Jambe et chaussure au premier plan.
    segment(hanche, genou, 11, short);
    segment(genou, pied, 6, peau);
    segment(pied.translate(-4, 2), pied.translate(4, 2), 6, chaussures);

    // Le débardeur est plus large aux épaules qu’à la taille.
    final buste = Path()
      ..moveTo(hanche.dx - 2, hanche.dy - 5)
      ..quadraticBezierTo(
        epaule.dx - 16, epaule.dy - 8, epaule.dx - 4, epaule.dy - 9,
      )
      ..quadraticBezierTo(
        epaule.dx + 7, epaule.dy - 10, epaule.dx + 7, epaule.dy - 1,
      )
      ..quadraticBezierTo(
        epaule.dx + 4, epaule.dy + 8, hanche.dx + 2, hanche.dy + 6,
      )
      ..close();

    peinture.color = couleur;
    canvas.drawPath(buste, peinture);
    segment(
      hanche.translate(3, -3),
      epaule.translate(-9, -5),
      2,
      Colors.white24,
    );

    // Cou, visage et cheveux.
    segment(epaule.translate(4, -2), tete.translate(-5, 2), 7, peau);
    cercle(tete, 8, peau);
    peinture.color = cheveux;
    canvas.drawArc(
      Rect.fromCircle(center: tete, radius: 8.2),
      3.14,
      3.14,
      false,
      peinture,
    );
    cercle(tete.translate(4, 1), 1.1, cheveux);

    // L’épaule et le haut du bras sont plus larges que l’avant-bras.
    segment(epaule, coude, 10, peau);
    cercle(epaule, 6, peau);
    segment(coude, main, 6, peau);
    segment(main.translate(-2, 2), main.translate(5, 2), 4, peau);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DessinPompes ancien) {
    return ancien.progression != progression || ancien.couleur != couleur;
  }
}