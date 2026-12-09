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

    Offset position(Offset debout, Offset accroupi) {
      return Offset.lerp(debout, accroupi, progression)!;
    }

    final largeur = size.width / 128;
    final hauteur = size.height / 96;
    final echelle = largeur < hauteur ? largeur : hauteur;

    canvas.save();
    canvas.translate(
      (size.width - 128 * echelle) / 2,
      (size.height - 96 * echelle) / 2,
    );
    canvas.scale(echelle);

    final epaule = position(const Offset(62, 28), const Offset(68, 43));
    final hanche = position(const Offset(61, 51), const Offset(46, 65));
    final genou = position(const Offset(64, 69), const Offset(77, 70));
    final tete = epaule.translate(3, -17);

    const cheville = Offset(61, 85);
    const chevilleArriere = Offset(51, 85);
    final genouArriere = genou.translate(-9, -2);

    peinture.color = const Color(0x18142D35);
    canvas.drawOval(const Rect.fromLTWH(32, 84, 61, 9), peinture);
    segment(const Offset(21, 91), const Offset(107, 91), 1.5, couleur);

    // Jambe arrière.
    segment(hanche.translate(-4, 0), genouArriere, 11, short);
    segment(genouArriere, chevilleArriere, 7, peauOmbre);
    segment(chevilleArriere, const Offset(59, 87), 6, chaussures);

    // Cuisse, mollet et chaussure au premier plan.
    segment(hanche, genou, 14, short);
    segment(genou, cheville, 9, peau);
    segment(cheville, const Offset(73, 87), 7, chaussures);

    // Débardeur, plus large aux épaules qu’à la taille.
    final buste = Path()
      ..moveTo(hanche.dx - 6, hanche.dy + 2)
      ..quadraticBezierTo(
        epaule.dx - 14, epaule.dy + 4, epaule.dx - 8, epaule.dy - 4,
      )
      ..quadraticBezierTo(
        epaule.dx, epaule.dy - 10, epaule.dx + 9, epaule.dy - 4,
      )
      ..quadraticBezierTo(
        epaule.dx + 14, epaule.dy + 4, hanche.dx + 6, hanche.dy + 3,
      )
      ..close();

    peinture.color = couleur;
    canvas.drawPath(buste, peinture);
    segment(epaule.translate(-5, 1), hanche.translate(-2, -3), 2, Colors.white24);

    // Cou, visage et cheveux.
    segment(epaule, tete.translate(0, 5), 7, peau);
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

    // Barre et bras plié.
    final barre = epaule.translate(0, -3);
    final main = barre.translate(16, 0);
    final coude = epaule.translate(18, 10);

    segment(barre.translate(-29, 0), barre.translate(29, 0), 3, short);
    for (final x in [-25.0, -20.0, 20.0, 25.0]) {
      segment(barre.translate(x, -6), barre.translate(x, 6), 3, short);
    }

    segment(epaule.translate(4, 2), coude, 9, peau);
    segment(coude, main, 6, peau);
    cercle(main, 3, peau);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DessinSquat ancien) {
    return ancien.progression != progression || ancien.couleur != couleur;
  }
}