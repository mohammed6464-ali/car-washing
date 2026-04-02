import 'package:flutter/foundation.dart';

class MainTabProvider extends ChangeNotifier {
  int index = 0;

  void setTab(int i) {
    index = i;
    notifyListeners();
  }
}
