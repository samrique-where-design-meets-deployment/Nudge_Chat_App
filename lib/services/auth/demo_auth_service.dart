import 'package:flutter/foundation.dart';

class DemoAuthService {
  static const demoEmail = 'demo@chat.app';
  static const demoPassword = 'chat123';

  static final ValueNotifier<String?> currentUser = ValueNotifier(null);

  static bool signIn(String email, String password) {
    if (email.trim().toLowerCase() != demoEmail || password != demoPassword) {
      return false;
    }

    currentUser.value = demoEmail;
    return true;
  }

  static void signOut() {
    currentUser.value = null;
  }
}
