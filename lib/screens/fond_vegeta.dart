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
              opacity: 0.28,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Transform.flip(
                      flipX: true,
                      child: Image.asset(
                        'assets/images/vegeta.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Image.asset(
                      'assets/images/broly.png',
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                      excludeFromSemantics: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}