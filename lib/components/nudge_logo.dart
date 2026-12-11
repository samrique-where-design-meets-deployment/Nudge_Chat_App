import 'package:flutter/material.dart';

class NudgeLogo extends StatelessWidget {
  const NudgeLogo({super.key, this.size = 48});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/nudge_logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: 'Nudge logo',
    );
  }
}
