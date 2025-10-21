import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../presentation/provider/theme_provider.dart';
import '../theme/model.dart';

mixin ThemeMixin<T extends StatefulWidget> on State<T> {
  late ThemeProvider themeProvider;

  bool get isDarkMode => themeProvider.themeType == ThemeType.dark;

  @override
  void initState() {
    themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    super.didChangeDependencies();
  }

}
