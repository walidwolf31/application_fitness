import 'package:flutter/material.dart';

import 'pose_animee.dart';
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
    return PoseAnimee(
      image: 'assets/images/vegeta_squat.png',
      taillePlanche: const Size(1254, 1254),
      cadres: const [
        Rect.fromLTRB(420, 0, 810, 466),
        Rect.fromLTRB(420, 484, 810, 862),
        Rect.fromLTRB(420, 907, 810, 1244),
      ],
      progression: _controleur.value,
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

