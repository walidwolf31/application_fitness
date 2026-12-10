import 'package:flutter/material.dart';

import 'pose_animee.dart';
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
  builder: (context, child) {
    return PoseAnimee(
      image: 'assets/images/vegeta_rowing.png',
      taillePlanche: const Size(1254, 1254),
      cadres: const [
        Rect.fromLTRB(480, 0, 770, 406),
        Rect.fromLTRB(480, 418, 770, 824),
        Rect.fromLTRB(480, 835, 770, 1242),
      ],
      progression: _controleur.value,
    );
  },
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

