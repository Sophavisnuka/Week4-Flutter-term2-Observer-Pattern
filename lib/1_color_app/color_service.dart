import 'package:flutter/material.dart';

enum CardType { red, blue }

class ColorService extends ChangeNotifier {
  // store the enum of card inside map instead of initialize 2 variable
  Map<CardType, int> tapCount = {
    CardType.red: 0,
    CardType.blue: 0
  };
  //method for read the tap count
  int getTapCount(CardType type) {
    return tapCount[type]!;
  }
  //method for increase the count
  void increaseTap(CardType type) {

    int currentValue = tapCount[type]!;
    int newValue = currentValue + 1;
    tapCount[type] = newValue;

    notifyListeners();
  }
}