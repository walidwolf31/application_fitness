import 'dart:math' as math;

import 'package:flutter/material.dart';

class PoseAnimee extends StatelessWidget {
  const PoseAnimee({
    super.key,
    required this.image,
    required this.taillePlanche,
    required this.cadres,
    required this.progression,
    this.tailleAffichage = const Size(244, 96),
  });

  final String image;
  final Size taillePlanche;
  final List<Rect> cadres;
  final double progression;
  final Size tailleAffichage;

  @override
  Widget build(BuildContext context) {
    final largeur = tailleAffichage.width;
final hauteur = tailleAffichage.height;

    final index = (progression * (cadres.length - 1)).round();
    final cadre = cadres[index];

    final largeurMax = cadres.map((rect) => rect.width).reduce(math.max);
    final hauteurMax = cadres.map((rect) => rect.height).reduce(math.max);
    final echelle = math.min(largeur / largeurMax, hauteur / hauteurMax);

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SizedBox(
        width: largeur,
        height: hauteur,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            width: cadre.width * echelle,
            height: cadre.height * echelle,
            child: ClipRect(
              child: Stack(
                children: [
                  Positioned(
                    left: -cadre.left * echelle,
                    top: -cadre.top * echelle,
                    width: taillePlanche.width * echelle,
                    height: taillePlanche.height * echelle,
                    child: Image.asset(
                      image,
                      fit: BoxFit.fill,
                      excludeFromSemantics: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}