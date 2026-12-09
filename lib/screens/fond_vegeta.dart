import 'package:flutter/material.dart';

class FondVegeta extends StatelessWidget {
  const FondVegeta({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.25,
              child: Image.asset(
                'assets/images/vegeta.png',
                fit: BoxFit.contain,
alignment: Alignment.center,
                excludeFromSemantics: true,
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}