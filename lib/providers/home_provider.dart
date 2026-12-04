import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  int tabIndex = 0;

  void changeTapIndex(int index) {
    tabIndex = index;
    notifyListeners();
  }
}
