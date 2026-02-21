import 'package:flutter/material.dart';
import 'package:week4_observer_practice/2_download_app/ui/providers/theme_color_provider.dart';

class ThemeColorService extends ChangeNotifier{
  void changeThemeColor(ThemeColor newColor) {
    currentThemeColor = newColor;
    notifyListeners();
  }
}

final ThemeColorService themeColorService = ThemeColorService();