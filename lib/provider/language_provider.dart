import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  bool _isArabic = false;

  bool get isArabic => _isArabic;

  void changeLanguage(bool value) {
    _isArabic = value;
    notifyListeners();
  }
}
