import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPBottomNavigationBarTheme {
  // private class
  WPBottomNavigationBarTheme._();

  //
  // Light Bottom Navigation Bar ThemeData
  //
  static BottomNavigationBarThemeData light = BottomNavigationBarThemeData(
    backgroundColor: WPColors.appWhiteDark.withValues(alpha: 0.1),
    selectedItemColor: WPColors.fireboxDark,
    elevation: 0,
    selectedLabelStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 13,
    ),
    unselectedLabelStyle: const TextStyle(
      fontSize: 13,
    ),
    unselectedItemColor: WPColors.fireboxDark.withValues(alpha: 0.55),
  );

  //
  //  Dark Bottom Navigation Bar ThemeData
  //
  static BottomNavigationBarThemeData dark = BottomNavigationBarThemeData(
    backgroundColor: WPColors.fireboxLight,
    selectedItemColor: WPColors.appWhite,
    selectedLabelStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 13,
    ),
    unselectedLabelStyle: const TextStyle(
      fontSize: 13,
    ),
    unselectedItemColor: WPColors.appWhite.withValues(alpha: 0.55),
  );

  //
  // Labanita Bottom Navigation Bar ThemeData
  //
  static BottomNavigationBarThemeData labanita = BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedItemColor: WPColors.labanitaText,
    selectedLabelStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 13,
    ),
    unselectedLabelStyle: const TextStyle(
      fontSize: 13,
    ),
    unselectedItemColor: WPColors.labanitaText.withValues(alpha: 0.55),
  );
}
