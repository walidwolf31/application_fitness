import 'package:flutter/material.dart';

class IllustrationExercice extends CustomPainter {
  const IllustrationExercice({
    required this.nom,
    required this.couleur,
  });

  final String nom;
  final Color couleur;

  @override
  void paint(Canvas canvas, Size size) {
    final trait = Paint()
      ..color = couleur
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    void ligne(List<Offset> points) {
      final chemin = Path()..moveTo(points.first.dx, points.first.dy);
      for (final point in points.skip(1)) {
        chemin.lineTo(point.dx, point.dy);
      }
      canvas.drawPath(chemin, trait);
    }

    void haltere(Offset centre) {
      ligne([centre.translate(-11, 0), centre.translate(11, 0)]);
      for (final x in [-8.0, 8.0]) {
        ligne([centre.translate(x, -5), centre.translate(x, 5)]);
      }
    }

    canvas.save();
    canvas.scale(size.width / 128, size.height / 112);

    switch (nom) {
      case 'Squat':
  canvas.drawCircle(const Offset(65, 24), 8, trait);
  ligne(const [Offset(64, 32), Offset(58, 49), Offset(47, 67)]);
  ligne(const [Offset(47, 67), Offset(78, 72), Offset(67, 94)]);
  ligne(const [Offset(47, 67), Offset(42, 78), Offset(40, 94)]);
  ligne(const [Offset(37, 94), Offset(48, 94)]);
  ligne(const [Offset(65, 94), Offset(78, 94)]);
  ligne(const [Offset(58, 43), Offset(76, 51), Offset(82, 39)]);
  ligne(const [Offset(34, 39), Offset(94, 39)]);
  for (final x in [39.0, 89.0]) {
    ligne([Offset(x, 31), Offset(x, 47)]);
  }
  break;
      case 'Pompes':
        canvas.drawCircle(const Offset(103, 49), 8, trait);
        ligne(const [Offset(95, 55), Offset(58, 67), Offset(20, 88)]);
        ligne(const [Offset(91, 57), Offset(77, 75), Offset(94, 94)]);
        ligne(const [Offset(20, 88), Offset(20, 94)]);
        break;

      case 'Rowing avec haltères':
        canvas.drawCircle(const Offset(93, 27), 8, trait);
        ligne(const [Offset(87, 33), Offset(77, 40), Offset(45, 56)]);
        ligne(const [Offset(45, 56), Offset(60, 73), Offset(53, 94)]);
        ligne(const [Offset(45, 56), Offset(34, 75), Offset(33, 94)]);
        ligne(const [Offset(77, 40), Offset(57, 46), Offset(72, 64)]);
        haltere(const Offset(72, 64));
        break;

      case 'Curl avec haltères':
        canvas.drawCircle(const Offset(62, 22), 9, trait);
        ligne(const [Offset(62, 31), Offset(62, 66)]);
        ligne(const [Offset(62, 66), Offset(48, 94)]);
        ligne(const [Offset(62, 66), Offset(76, 94)]);
        ligne(const [Offset(62, 42), Offset(48, 61), Offset(37, 44)]);
        ligne(const [Offset(62, 42), Offset(76, 61), Offset(87, 44)]);
        haltere(const Offset(37, 44));
        haltere(const Offset(87, 44));
        break;

      case 'Développé épaules':
        canvas.drawCircle(const Offset(64, 39), 9, trait);
        ligne(const [Offset(64, 48), Offset(64, 70)]);
        ligne(const [Offset(64, 70), Offset(48, 94)]);
        ligne(const [Offset(64, 70), Offset(80, 94)]);
        ligne(const [Offset(64, 53), Offset(45, 39), Offset(41, 17)]);
        ligne(const [Offset(64, 53), Offset(83, 39), Offset(87, 17)]);
        haltere(const Offset(41, 17));
        haltere(const Offset(87, 17));
        break;
    }

    canvas.drawLine(const Offset(14, 97), const Offset(114, 97), trait);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant IllustrationExercice ancien) {
    return ancien.nom != nom || ancien.couleur != couleur;
  }
}