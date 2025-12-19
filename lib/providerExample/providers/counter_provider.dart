import 'package:flutter/material.dart';


/*
Provider
“State lives outside the widget.
Widgets listen to the provider and rebuild automatically.” 
*/

// The ChangeNotifier class holds the state and business logic. This is the buysiness logic
class CounterProvideService extends ChangeNotifier {
  int count = 0;

  void increment() {
    count++;

    //Notify listening widget to rebuild
    notifyListeners();
  }
}
