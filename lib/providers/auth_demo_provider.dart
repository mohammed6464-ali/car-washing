import 'package:flutter/foundation.dart';

/// Simple demo flag — no real authentication.
class AuthDemoProvider extends ChangeNotifier {
  bool isLoggedIn = false;

  void loginDemo() {
    isLoggedIn = true;
    notifyListeners();
  }

  void logoutDemo() {
    isLoggedIn = false;
    notifyListeners();
  }
}
