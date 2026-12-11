import 'package:flutter/material.dart';
import 'package:nudge/components/nudge_logo.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [NudgeLogo(size: 32), SizedBox(width: 8), Text('Settings')],
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF142B3B),
      ),
    );
  }
}
