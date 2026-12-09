import 'package:flutter/material.dart';

class FondGym extends StatelessWidget {
  const FondGym({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final couleur = Theme.of(context).colorScheme.primary;

    return Stack(
      fit: StackFit.expand,
      children: [
        IgnorePointer(
          child: CustomPaint(painter: _DessinGym(couleur)),
        ),
        child,
      ],
    );
  }
}

class _DessinGym extends CustomPainter {
  const _DessinGym(this.couleur);

  final Color couleur;

  @override
  void paint(Canvas canvas, Size size) {
    final trait = Paint()
      ..color = couleur.withAlpha(30)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    void haltere(Offset position, double angle) {
      canvas.save();
      canvas.translate(position.dx, position.dy);
      canvas.rotate(angle);

      canvas.drawLine(const Offset(-26, 0), const Offset(26, 0), trait);

      for (final x in [-35.0, 35.0]) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(x, 0),
              width: 16,
              height: 40,
            ),
            const Radius.circular(4),
          ),
          trait,
        );
      }

      canvas.restore();
    }

    void disque(Offset position, double rayon) {
      canvas.drawCircle(position, rayon, trait);
      canvas.drawCircle(position, rayon * 0.75, trait);
      canvas.drawCircle(position, rayon * 0.20, trait);
    }

    haltere(Offset(size.width * 0.10, size.height * 0.20), -0.5);
    disque(Offset(size.width * 0.91, size.height * 0.26), 48);
    disque(Offset(size.width * 0.07, size.height * 0.77), 56);
    haltere(Offset(size.width * 0.91, size.height * 0.85), 0.55);
  }

  @override
  bool shouldRepaint(covariant _DessinGym ancien) {
    return ancien.couleur != couleur;
  }
}