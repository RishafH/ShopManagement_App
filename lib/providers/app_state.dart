import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  // Add your state management logic here

  // Example: Current user
  String _userName = 'Admin';

  String get userName => _userName;

  void setUserName(String name) {
    _userName = name;
    notifyListeners();
  }

  // Add more state variables as needed
}
