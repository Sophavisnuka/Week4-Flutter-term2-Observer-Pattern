import 'package:flutter/material.dart';

enum CardType {
  red(Colors.red),
  blue(Colors.blue),
  green(Colors.green),
  yellow(Colors.yellow),
  pink(Colors.pink),
  orange(Colors.orange);

  final Color color;

  const CardType(this.color);
}

class ColorService extends ChangeNotifier {
  // store the enum of card inside map instead of initialize 2 variable
  Map<CardType, int> tapCount = {};

  ColorService() {
    for(final CardType type in CardType.values) {
      tapCount[type] = 0;
    }
  }
  //method for read the tap count
  int getTapCount(CardType type) {
    return tapCount[type] ?? 0;
  }
  //method for increase the count
  void increaseTap(CardType type) {

    int currentValue = getTapCount(type);
    int newValue = currentValue + 1;
    tapCount[type] = newValue;

    notifyListeners();
  }
}