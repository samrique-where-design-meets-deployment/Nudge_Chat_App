import 'package:flutter/material.dart';
import 'package:nudge/pages/home_page.dart';
import 'package:nudge/pages/login_page.dart';
import 'package:nudge/services/auth/demo_auth_service.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: DemoAuthService.currentUser,
      builder: (context, user, child) {
        return user == null ? const LoginPage() : const HomePage();
      },
    );
  }
}
