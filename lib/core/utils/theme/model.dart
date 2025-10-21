import 'package:flutter/material.dart';
import 'package:m_one_todos_task/core/utils/theme/theme.dart';
import 'package:m_one_todos_task/domain/models/todo.dart';

enum ThemeType {
  light,
  dark,
}
extension ThemeTypeAddition on ThemeType {
  ThemeData get themeData {
    switch (this) {
      case ThemeType.light:
        return TodosTheme.light;
      case ThemeType.dark:
        return TodosTheme.dark;;
    }
  }

}