

import 'pose_animee.dart';
import 'package:flutter/material.dart';

class CurlAnime extends StatefulWidget {
  const CurlAnime({super.key, required this.couleur});

  final Color couleur;

  @override
  State<CurlAnime> createState() => _CurlAnimeState();
}

class _CurlAnimeState extends State<CurlAnime>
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
      image: 'assets/images/vegeta_curl.png',
      taillePlanche: const Size(1254, 1254),
      cadres: const [
        Rect.fromLTRB(500, 0, 745, 405),
        Rect.fromLTRB(500, 423, 745, 824),
        Rect.fromLTRB(500, 842, 745, 1243),
      ],
      progression: _controleur.value,
    );
  },
),
        TextButton.icon(
          onPressed: _basculerAnimation,
          icon: Icon(enCours ? Icons.pause : Icons.play_arrow),
          label: Text(enCours ? 'Pause' : 'Animer le curl'),
        ),
      ],
    );
  }
}

