import 'package:nudge/services/auth/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:nudge/themes/light_mode.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
      theme: lighMode,
    );
  }
}
