import 'package:flutter/material.dart';
import '../l10n/en.dart';
import '../l10n/bn.dart';

class AppLanguage extends ChangeNotifier {
  bool isEnglish = true;


  Map<String, String> get strings =>
      isEnglish ? EnStrings.values : BnStrings.values;

  void setEnglish() {
    isEnglish = true;
    notifyListeners();
  }

  void setBengali() {
    isEnglish = false;
    notifyListeners();
  }
}