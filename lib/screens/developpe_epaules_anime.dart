import 'package:flutter/material.dart';

import 'pose_animee.dart';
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
  builder: (context, child) {
    return PoseAnimee(
      image: 'assets/images/vegeta_developpe_epaules.png',
      taillePlanche: const Size(1254, 1254),
      cadres: const [
        Rect.fromLTRB(495, 0, 755, 402),
        Rect.fromLTRB(495, 423, 755, 819),
        Rect.fromLTRB(495, 833, 755, 1250),
      ],
      progression: _controleur.value,
    );
  },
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

