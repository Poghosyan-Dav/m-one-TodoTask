import 'package:flutter/material.dart';

import '../../core/utils/theme/model.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeProvider({required ThemeType themeType}) : _themeType = themeType;

  ThemeType? _themeType;
  ThemeType? get themeType => _themeType;

  set themeType(ThemeType? themeType) {
    _themeType = themeType;
    notifyListeners();
  }
}
