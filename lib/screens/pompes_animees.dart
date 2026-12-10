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
          builder: (context, child) {
            final index = (_controleur.value * 2).round();
            return _PoseVegeta(index: index);
          },
        ),
        TextButton.icon(
          onPressed: _basculerAnimation,
          icon: Icon(
            enCours ? Icons.pause : Icons.play_arrow,
            color: widget.couleur,
          ),
          label: Text(enCours ? 'Pause' : 'Animer les pompes'),
        ),
      ],
    );
  }
}

class _PoseVegeta extends StatelessWidget {
  const _PoseVegeta({required this.index});

  final int index;

  // Positions des trois dessins sur la planche de 1254 × 1254 pixels.
  static const _poses = [
    (debut: 0, fin: 475, sol: 462),
    (debut: 475, fin: 865, sol: 839),
    (debut: 920, fin: 1240, sol: 1222),
  ];

  @override
  Widget build(BuildContext context) {
    const largeur = 244.0;
    const hauteur = 96.0;
    const echelle = largeur / 1254;
    final pose = _poses[index];

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SizedBox(
        width: largeur,
        height: hauteur,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: 0,
              top: hauteur - (pose.sol - pose.debut) * echelle - 4,
              width: largeur,
              height: (pose.fin - pose.debut) * echelle,
              child: ClipRect(
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: -pose.debut * echelle,
                      width: largeur,
                      height: largeur,
                      child: Image.asset(
                        'assets/images/vegeta_pompes.png',
                        fit: BoxFit.fill,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}