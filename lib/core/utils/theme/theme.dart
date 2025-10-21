import 'package:flutter/material.dart';



// theme.dart
class TodosTheme {
  static ThemeData get light {
    return ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 117, 81, 247),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7551F7),
          background:const Color(0xFF7551F7), // Add this
          surface: Colors.white, // Optional: for surface areas
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color.fromARGB(255, 117, 81, 247),
        )
    );
  }

  static ThemeData get dark {
    return ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 16, 46, 59),
        ),
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: const Color(0xFF3813D3),
          background:  const Color(0xFF3813D3), // Add this
          surface: const Color(0xFF1E1E1E), // Optional: for surface areas
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF102E3B),
        )
    );
  }
}