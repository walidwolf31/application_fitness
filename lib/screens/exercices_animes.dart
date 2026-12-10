import 'package:flutter/material.dart';

import 'pose_animee.dart';
class ExerciceAnime extends StatefulWidget {
  const ExerciceAnime({
    super.key,
    required this.nom,
    required this.couleur,
  });

  final String nom;
  final Color couleur;

  @override
  State<ExerciceAnime> createState() => _ExerciceAnimeState();
}

class _ExerciceAnimeState extends State<ExerciceAnime>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controleur;

  @override
  void initState() {
    super.initState();
    _controleur = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  void _basculer() {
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
    final mouvement = _mouvements[widget.nom];

    if (mouvement == null) {
      return Icon(Icons.fitness_center, size: 56, color: widget.couleur);
    }

    final enCours = _controleur.isAnimating;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
  animation: _controleur,
  builder: (context, child) {
    if (widget.nom == 'Fentes arrière') {
      return PoseAnimee(
        image: 'assets/images/vegeta_fentes.png',
        taillePlanche: const Size(1254, 1254),
        cadres: const [
          Rect.fromLTRB(375, 0, 705, 415),
          Rect.fromLTRB(422, 422, 752, 831),
          Rect.fromLTRB(471, 860, 801, 1228),
        ],
        progression: _controleur.value,
      );
    }
    if (widget.nom == 'Pont fessier') {
  return PoseAnimee(
    image: 'assets/images/vegeta_pont_fessier.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(220, 106, 965, 371),
      Rect.fromLTRB(220, 510, 965, 773),
      Rect.fromLTRB(220, 899, 965, 1175),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Développé couché avec haltères') {
  return PoseAnimee(
    image: 'assets/images/vegeta_developpe_couche.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(240, 65, 960, 353),
      Rect.fromLTRB(240, 430, 960, 769),
      Rect.fromLTRB(240, 817, 960, 1205),
    ],
    progression: _controleur.value,
  );
}

if (widget.nom == 'Pompes inclinées') {
  return PoseAnimee(
    image: 'assets/images/vegeta_pompes_inclinees.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(225, 0, 1075, 471),
      Rect.fromLTRB(225, 480, 1075, 865),
      Rect.fromLTRB(225, 879, 1075, 1230),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Tirage vertical') {
  return PoseAnimee(
    image: 'assets/images/vegeta_tirage_vertical.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(470, 0, 820, 439),
      Rect.fromLTRB(470, 442, 820, 845),
      Rect.fromLTRB(470, 848, 820, 1254),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Rowing à un bras') {
  return PoseAnimee(
    image: 'assets/images/vegeta_rowing_un_bras.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(380, 0, 860, 409),
      Rect.fromLTRB(380, 416, 860, 828),
      Rect.fromLTRB(380, 835, 860, 1245),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Curl marteau') {
  return PoseAnimee(
    image: 'assets/images/vegeta_curl_marteau.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(500, 0, 750, 418),
      Rect.fromLTRB(500, 421, 750, 836),
      Rect.fromLTRB(500, 839, 750, 1254),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Extension triceps à la poulie') {
  return PoseAnimee(
    image: 'assets/images/vegeta_extension_triceps.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(490, 0, 795, 404),
      Rect.fromLTRB(490, 420, 795, 825),
      Rect.fromLTRB(490, 841, 795, 1245),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Élévations latérales') {
  return PoseAnimee(
    image: 'assets/images/vegeta_elevations_laterales.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(435, 5, 815, 391),
      Rect.fromLTRB(435, 423, 815, 809),
      Rect.fromLTRB(435, 842, 815, 1227),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Oiseau avec haltères') {
  return PoseAnimee(
    image: 'assets/images/vegeta_oiseau.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(360, 0, 890, 401),
      Rect.fromLTRB(360, 425, 890, 806),
      Rect.fromLTRB(360, 832, 890, 1235),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Jumping jacks') {
  return PoseAnimee(
    image: 'assets/images/vegeta_jumping_jacks.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(395, 0, 860, 413),
      Rect.fromLTRB(395, 416, 860, 826),
      Rect.fromLTRB(395, 832, 860, 1248),
    ],
    progression: _controleur.value,
  );
}
if (widget.nom == 'Montées de genoux') {
  return PoseAnimee(
    image: 'assets/images/vegeta_montees_genoux.png',
    taillePlanche: const Size(1254, 1254),
    cadres: const [
      Rect.fromLTRB(520, 0, 735, 417),
      Rect.fromLTRB(520, 418, 735, 829),
      Rect.fromLTRB(520, 832, 735, 1254),
    ],
    progression: _controleur.value,
  );
}
    return CustomPaint(
      size: const Size(176, 100),
      painter: _DessinExercice(
        mouvement: mouvement,
        couleur: widget.couleur,
        progression: Curves.easeInOut.transform(_controleur.value),
      ),
    );
  },
),
        TextButton.icon(
          onPressed: _basculer,
          icon: Icon(enCours ? Icons.pause : Icons.play_arrow),
          label: Text(enCours ? 'Pause' : 'Animer l’exercice'),
        ),
      ],
    );
  }
}

enum _Materiel { aucun, haltere, banc, bancAvecHaltere, poulie }

typedef _Mouvement = ({
  List<Offset> depart,
  List<Offset> arrivee,
  _Materiel materiel,
});

// Ordre des points : tête, épaule, hanche, genou, pied,
// coude, main, genou arrière, pied arrière.
const Map<String, _Mouvement> _mouvements = {
  'Fentes arrière': (
    depart: [
      Offset(70, 16), Offset(68, 32), Offset(65, 55),
      Offset(73, 72), Offset(76, 90), Offset(62, 45),
      Offset(61, 57), Offset(57, 73), Offset(51, 90),
    ],
    arrivee: [
      Offset(64, 29), Offset(62, 44), Offset(58, 68),
      Offset(82, 72), Offset(76, 90), Offset(55, 57),
      Offset(53, 69), Offset(37, 82), Offset(22, 90),
    ],
    materiel: _Materiel.aucun,
  ),
  'Pont fessier': (
    depart: [
      Offset(20, 82), Offset(34, 87), Offset(66, 85),
      Offset(91, 63), Offset(110, 89), Offset(46, 89),
      Offset(60, 89), Offset(85, 65), Offset(104, 89),
    ],
    arrivee: [
      Offset(20, 82), Offset(34, 87), Offset(65, 68),
      Offset(91, 59), Offset(110, 89), Offset(46, 89),
      Offset(60, 89), Offset(85, 62), Offset(104, 89),
    ],
    materiel: _Materiel.aucun,
  ),
  'Développé couché avec haltères': (
    depart: [
      Offset(26, 56), Offset(41, 62), Offset(76, 64),
      Offset(93, 68), Offset(97, 90), Offset(54, 61),
      Offset(55, 42), Offset(86, 68), Offset(89, 90),
    ],
    arrivee: [
      Offset(26, 56), Offset(41, 62), Offset(76, 64),
      Offset(93, 68), Offset(97, 90), Offset(45, 43),
      Offset(45, 24), Offset(86, 68), Offset(89, 90),
    ],
    materiel: _Materiel.bancAvecHaltere,
  ),
  'Pompes inclinées': (
    depart: [
      Offset(104, 34), Offset(90, 44), Offset(56, 64),
      Offset(38, 75), Offset(20, 90), Offset(96, 59),
      Offset(104, 74), Offset(34, 76), Offset(16, 90),
    ],
    arrivee: [
      Offset(109, 48), Offset(96, 56), Offset(57, 70),
      Offset(38, 79), Offset(20, 90), Offset(85, 65),
      Offset(104, 74), Offset(34, 79), Offset(16, 90),
    ],
    materiel: _Materiel.banc,
  ),
  'Tirage vertical': (
    depart: [
      Offset(63, 32), Offset(67, 46), Offset(64, 69),
      Offset(88, 70), Offset(88, 90), Offset(73, 30),
      Offset(77, 13), Offset(81, 71), Offset(80, 90),
    ],
    arrivee: [
      Offset(63, 32), Offset(67, 46), Offset(64, 69),
      Offset(88, 70), Offset(88, 90), Offset(60, 56),
      Offset(76, 43), Offset(81, 71), Offset(80, 90),
    ],
    materiel: _Materiel.poulie,
  ),
  'Rowing à un bras': (
    depart: [
      Offset(94, 26), Offset(79, 37), Offset(45, 52),
      Offset(61, 69), Offset(58, 90), Offset(79, 55),
      Offset(80, 75), Offset(50, 68), Offset(44, 90),
    ],
    arrivee: [
      Offset(94, 26), Offset(79, 37), Offset(45, 52),
      Offset(61, 69), Offset(58, 90), Offset(57, 38),
      Offset(64, 56), Offset(50, 68), Offset(44, 90),
    ],
    materiel: _Materiel.bancAvecHaltere,
  ),
  'Curl marteau': (
    depart: [
      Offset(63, 18), Offset(63, 34), Offset(62, 57),
      Offset(68, 74), Offset(70, 90), Offset(68, 51),
      Offset(70, 69), Offset(56, 74), Offset(54, 90),
    ],
    arrivee: [
      Offset(63, 18), Offset(63, 34), Offset(62, 57),
      Offset(68, 74), Offset(70, 90), Offset(68, 51),
      Offset(81, 39), Offset(56, 74), Offset(54, 90),
    ],
    materiel: _Materiel.haltere,
  ),
  'Extension triceps à la poulie': (
    depart: [
      Offset(69, 19), Offset(65, 35), Offset(60, 57),
      Offset(65, 75), Offset(66, 90), Offset(73, 51),
      Offset(88, 43), Offset(54, 74), Offset(52, 90),
    ],
    arrivee: [
      Offset(69, 19), Offset(65, 35), Offset(60, 57),
      Offset(65, 75), Offset(66, 90), Offset(73, 51),
      Offset(77, 69), Offset(54, 74), Offset(52, 90),
    ],
    materiel: _Materiel.poulie,
  ),
  'Élévations latérales': (
    depart: [
      Offset(64, 17), Offset(64, 33), Offset(64, 57),
      Offset(72, 73), Offset(75, 90), Offset(81, 49),
      Offset(84, 66), Offset(56, 73), Offset(53, 90),
    ],
    arrivee: [
      Offset(64, 17), Offset(64, 33), Offset(64, 57),
      Offset(72, 73), Offset(75, 90), Offset(88, 36),
      Offset(105, 34), Offset(56, 73), Offset(53, 90),
    ],
    materiel: _Materiel.haltere,
  ),
  'Oiseau avec haltères': (
    depart: [
      Offset(88, 24), Offset(75, 36), Offset(49, 54),
      Offset(63, 70), Offset(60, 90), Offset(77, 53),
      Offset(82, 70), Offset(51, 71), Offset(46, 90),
    ],
    arrivee: [
      Offset(88, 24), Offset(75, 36), Offset(49, 54),
      Offset(63, 70), Offset(60, 90), Offset(93, 38),
      Offset(108, 34), Offset(51, 71), Offset(46, 90),
    ],
    materiel: _Materiel.haltere,
  ),
    'Jumping jacks': (
    depart: [
      Offset(64, 22), Offset(64, 38), Offset(64, 58),
      Offset(69, 74), Offset(70, 90), Offset(75, 53),
      Offset(77, 68), Offset(59, 74), Offset(58, 90),
    ],
    arrivee: [
      Offset(64, 24), Offset(64, 40), Offset(64, 60),
      Offset(80, 74), Offset(94, 90), Offset(85, 29),
      Offset(77, 13), Offset(48, 74), Offset(34, 90),
    ],
    materiel: _Materiel.aucun,
  ),
  'Montées de genoux': (
    depart: [
      Offset(65, 17), Offset(63, 33), Offset(60, 56),
      Offset(85, 55), Offset(77, 74), Offset(53, 46),
      Offset(43, 38), Offset(56, 73), Offset(56, 90),
    ],
    arrivee: [
      Offset(65, 17), Offset(63, 33), Offset(60, 56),
      Offset(59, 73), Offset(60, 90), Offset(68, 46),
      Offset(83, 42), Offset(82, 55), Offset(73, 74),
    ],
    materiel: _Materiel.aucun,
  ),
};

class _DessinExercice extends CustomPainter {
  const _DessinExercice({
    required this.mouvement,
    required this.couleur,
    required this.progression,
  });

  final _Mouvement mouvement;
  final Color couleur;
  final double progression;

  @override
  void paint(Canvas canvas, Size size) {
    const peau = Color(0xFFCB8863);
    const ombre = Color(0xFFA7694D);
    const short = Color(0xFF26384B);
    const cheveux = Color(0xFF282220);
    const chaussures = Color(0xFFBEF264);
    final peinture = Paint()..strokeCap = StrokeCap.round;

    Offset point(int index) => Offset.lerp(
          mouvement.depart[index],
          mouvement.arrivee[index],
          progression,
        )!;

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

    final tete = point(0);
    final epaule = point(1);
    final hanche = point(2);
    final genou = point(3);
    final pied = point(4);
    final coude = point(5);
    final main = point(6);
    final genouArriere = point(7);
    final piedArriere = point(8);

    final largeur = size.width / 128;
    final hauteur = size.height / 100;
    final echelle = largeur < hauteur ? largeur : hauteur;

    canvas.save();
    canvas.translate((size.width - 128 * echelle) / 2, 0);
    canvas.scale(echelle);
    segment(const Offset(8, 93), const Offset(120, 93), 1.5, couleur);

    final materiel = mouvement.materiel;
    if (materiel == _Materiel.banc ||
        materiel == _Materiel.bancAvecHaltere) {
      // Le banc est sous le dos au développé et devant le corps au rowing.
      final bancCouche = mouvement.depart[2].dx > 70;
      final x = bancCouche ? 21.0 : 96.0;
      final y = bancCouche ? 72.0 : 78.0;
      final longueur = bancCouche ? 61.0 : 24.0;

      segment(Offset(x, y), Offset(x + longueur, y), 5, short);
      segment(Offset(x + 4, y), Offset(x + 4, 91), 3, short);
      segment(
        Offset(x + longueur - 4, y),
        Offset(x + longueur - 4, 91),
        3,
        short,
      );
    }

    if (materiel == _Materiel.poulie) {
      segment(const Offset(112, 9), const Offset(112, 91), 4, short);
      segment(const Offset(76, 9), const Offset(112, 9), 3, short);
      segment(const Offset(76, 9), main, 1.5, short);
    }

    segment(hanche, genouArriere, 10, short);
    segment(genouArriere, piedArriere, 6, ombre);
    segment(piedArriere.translate(-4, 0), piedArriere, 5, chaussures);

    segment(hanche, genou, 12, short);
    segment(genou, pied, 7, peau);
    segment(pied, pied.translate(5, 0), 6, chaussures);

    // Le débardeur s’oriente avec le buste.
    final axe = hanche - epaule;
    final perpendiculaire = Offset(-axe.dy, axe.dx) / axe.distance;
    final bordEpaule = perpendiculaire * 8;
    final bordHanche = perpendiculaire * 5;
    final buste = Path()
      ..addPolygon([
        epaule + bordEpaule,
        hanche + bordHanche,
        hanche - bordHanche,
        epaule - bordEpaule,
      ], true);

    peinture.color = couleur;
    canvas.drawPath(buste, peinture);

    segment(epaule, tete, 6, peau);
    cercle(tete, 7.5, peau);
    peinture.color = cheveux;
    canvas.drawArc(
      Rect.fromCircle(center: tete, radius: 7.5),
      3.14159,
      3.14159,
      false,
      peinture,
    );

    segment(epaule, coude, 9, ombre);
    cercle(epaule, 5, peau);
    segment(coude, main, 6, peau);
    if (mouvement == _mouvements['Jumping jacks']) {
  final autreCoude = Offset(2 * epaule.dx - coude.dx, coude.dy);
  final autreMain = Offset(2 * epaule.dx - main.dx, main.dy);

  segment(epaule, autreCoude, 9, ombre);
  segment(autreCoude, autreMain, 6, peau);
  cercle(autreMain, 2.5, peau);
}

    if (materiel == _Materiel.haltere ||
        materiel == _Materiel.bancAvecHaltere) {
      segment(main.translate(-7, 0), main.translate(7, 0), 2.5, short);
      for (final x in [-6.0, 6.0]) {
        segment(main.translate(x, -4), main.translate(x, 4), 4, short);
      }
    }
    cercle(main, 2.5, peau);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DessinExercice ancien) {
    return ancien.mouvement != mouvement ||
        ancien.couleur != couleur ||
        ancien.progression != progression;
  }
}
const _miniaturesVegeta = <String, (String, Rect)>{
  'Squat': ('vegeta_squat.png', Rect.fromLTRB(420, 907, 810, 1244)),
  'Pompes': ('vegeta_pompes.png', Rect.fromLTRB(150, 475, 1140, 865)),
  'Rowing avec haltères': (
    'vegeta_rowing.png',
    Rect.fromLTRB(490, 843, 755, 1242),
  ),
  'Curl avec haltères': (
    'vegeta_curl.png',
    Rect.fromLTRB(500, 842, 745, 1243),
  ),
  'Développé épaules': (
    'vegeta_developpe_epaules.png',
    Rect.fromLTRB(495, 833, 755, 1250),
  ),
  'Fentes arrière': (
    'vegeta_fentes.png',
    Rect.fromLTRB(471, 860, 801, 1228),
  ),
  'Pont fessier': (
    'vegeta_pont_fessier.png',
    Rect.fromLTRB(220, 899, 965, 1175),
  ),
  'Développé couché avec haltères': (
    'vegeta_developpe_couche.png',
    Rect.fromLTRB(240, 817, 960, 1205),
  ),
  'Pompes inclinées': (
    'vegeta_pompes_inclinees.png',
    Rect.fromLTRB(225, 480, 1075, 865),
  ),
  'Tirage vertical': (
    'vegeta_tirage_vertical.png',
    Rect.fromLTRB(470, 848, 820, 1254),
  ),
  'Rowing à un bras': (
    'vegeta_rowing_un_bras.png',
    Rect.fromLTRB(380, 835, 860, 1245),
  ),
  'Curl marteau': (
    'vegeta_curl_marteau.png',
    Rect.fromLTRB(500, 839, 750, 1254),
  ),
  'Extension triceps à la poulie': (
    'vegeta_extension_triceps.png',
    Rect.fromLTRB(490, 841, 795, 1245),
  ),
  'Élévations latérales': (
    'vegeta_elevations_laterales.png',
    Rect.fromLTRB(435, 842, 815, 1227),
  ),
  'Oiseau avec haltères': (
    'vegeta_oiseau.png',
    Rect.fromLTRB(360, 832, 890, 1235),
  ),
  'Jumping jacks': (
    'vegeta_jumping_jacks.png',
    Rect.fromLTRB(395, 832, 860, 1248),
  ),
  'Montées de genoux': (
    'vegeta_montees_genoux.png',
    Rect.fromLTRB(520, 832, 735, 1254),
  ),
};

class MiniatureExercice extends StatelessWidget {
  const MiniatureExercice({super.key, required this.nom});

  final String nom;

  @override
  Widget build(BuildContext context) {
    final couleurs = Theme.of(context).colorScheme;
    final miniature = _miniaturesVegeta[nom];

    return Container(
      width: 68,
      height: 48,
      decoration: BoxDecoration(
        color: couleurs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: miniature == null
            ? Icon(Icons.fitness_center, color: couleurs.primary)
            : PoseAnimee(
                image: 'assets/images/${miniature.$1}',
                taillePlanche: const Size(1254, 1254),
                cadres: [miniature.$2],
                progression: 0,
                tailleAffichage: const Size(60, 42),
              ),
      ),
    );
  }
}