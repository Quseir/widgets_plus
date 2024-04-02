import 'package:flutter/material.dart';

import 'package:widgets_plus/settings/button.settings.dart';
import 'package:widgets_plus/settings/textfield.settings.dart';

import 'colors.themes.dart';

class Themes {
  static final light = ThemeData(
    package: 'widgets_plus',
    fontFamily: 'SegoeUI',

    primaryColorLight: WPColors.fireboxLight,
    primaryColor: WPColors.fireboxBlack,
    primaryColorDark: WPColors.fireboxDark,

    brightness: Brightness.light,

    // Background Color
    scaffoldBackgroundColor: WPColors.appWhite,

    bottomAppBarTheme: const BottomAppBarTheme(
      color: WPColors.appWhite,
    ),

    // textfield, textformfield
// Theme.of(context).textTheme.displayMedium,
    inputDecorationTheme: InputDecorationTheme(
      //
      alignLabelWithHint: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      labelStyle: const TextStyle(
        fontSize: 23,
        color: WPColors.grey4,
        decorationThickness: 60,
      ),
      // hint
      hintStyle: const TextStyle(
        // hint font size
        fontSize: 20.0,
        // hint color
        color: WPColors.grey4,
        fontWeight: FontWeight.normal,
      ),
      // border
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: WPColors.gray,
        ),
      ),
      // disabled Border
      disabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: WPColors.gray,
        ),
      ),
      // enabled border
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: WPColors.gray,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      // focused border
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          color: WPColors.blue,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(
            TextFieldSettings.borderRadius,
          ),
        ),
      ),
      // error Border
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          color: WPColors.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      errorStyle: const TextStyle(
        color: WPColors.pink,
      ),
      // focused Error Border
      focusedErrorBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthLarge,
          color: WPColors.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      counterStyle: const TextStyle(
        color: WPColors.grey4,
      ),
      errorMaxLines: 1,
      fillColor: WPColors.fireboxBlack.withOpacity(0.015),
    ),

    //
    // splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    //

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: WPColors.pink,
      elevation: 0,
      foregroundColor: WPColors.appWhite,
      // Button Shadow Elevation
      highlightElevation: 0,
    ),

    //
    // Bottom Navigation Bar Theme
    //
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: WPColors.appWhiteDark.withOpacity(0.1),
      selectedItemColor: WPColors.fireboxDark,
      elevation: 0,
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 13,
      ),
      unselectedItemColor: WPColors.fireboxDark.withOpacity(0.55),
    ),
// elevated Button Theme

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: WPColors.blue,
        foregroundColor: WPColors.appWhite,
        textStyle: const TextStyle(
          fontSize: 18,
          fontFamily: 'SegoeUI',
          package: 'widgets_plus',
        ),
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(ButtonSettings.borderRadius), // <-- Radius
        ),
      ),
    ),
  );

//
//
//
//
//
//
//
//
//
//
//
//
//
//

  static final dark = ThemeData(
    package: 'widgets_plus',
    fontFamily: 'SegoeUI',
    //

    //
    primaryColorLight: WPColors.appWhiteLight,
    primaryColor: WPColors.appWhite,
    primaryColorDark: WPColors.appWhiteDark,
    //

    // Background Color
    scaffoldBackgroundColor: WPColors.fireboxBlack,
    //

    textTheme: const TextTheme().copyWith(
      // display
      displayLarge: const TextStyle(
        color: WPColors.appWhite,
      ),
      displayMedium: const TextStyle(
        color: WPColors.appWhite,
      ),
      displaySmall: const TextStyle(
        color: WPColors.appWhite,
      ),
      // headline
      headlineLarge: const TextStyle(
        color: WPColors.appWhite,
      ),
      headlineMedium: const TextStyle(
        color: WPColors.appWhite,
      ),
      headlineSmall: const TextStyle(
        color: WPColors.appWhite,
      ),
      // title
      titleLarge: const TextStyle(
        color: WPColors.appWhite,
      ),
      titleMedium: const TextStyle(
        color: WPColors.appWhite,
      ),
      titleSmall: const TextStyle(
        color: WPColors.appWhite,
      ),
      // body
      bodyLarge: const TextStyle(
        color: WPColors.appWhite,
      ),
      bodyMedium: const TextStyle(
        color: WPColors.appWhite,
      ),
      bodySmall: const TextStyle(
        color: WPColors.appWhite,
      ),
      // label
      labelLarge: const TextStyle(
        color: WPColors.appWhite,
      ),
      labelMedium: const TextStyle(
        color: WPColors.appWhite,
      ),
      labelSmall: const TextStyle(
        color: WPColors.appWhite,
      ),
    ),

    bottomAppBarTheme: const BottomAppBarTheme(
      color: WPColors.fireboxBlack,
    ),

    inputDecorationTheme: InputDecorationTheme(
      //
      alignLabelWithHint: true,
      //
      contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      //
      labelStyle: TextStyle(
        fontSize: 23,
        color: WPColors.appWhite.withOpacity(0.8),
        decorationThickness: 60,
      ),

      // hint
      hintStyle: TextStyle(
        // hint font size
        fontSize: 20.0,
        // hint color
        color: WPColors.appWhite.withOpacity(0.3),
        fontWeight: FontWeight.normal,
      ),
      // border
      border: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: WPColors.appWhite.withOpacity(0.3),
        ),
      ),
      // disabled Border
      disabledBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: WPColors.appWhite.withOpacity(0.3),
        ),
      ),
      // enabled border
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: WPColors.appWhite.withOpacity(0.3),
        ),
        borderRadius: const BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      // focused border
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          color: WPColors.blue,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(
            TextFieldSettings.borderRadius,
          ),
        ),
      ),
      // error Border
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          color: WPColors.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      errorStyle: const TextStyle(
        color: WPColors.pink,
      ),
      // focused Error Border
      focusedErrorBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthLarge,
          color: WPColors.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      counterStyle: const TextStyle(
        color: WPColors.grey4,
      ),
      errorMaxLines: 1,

      fillColor: WPColors.appWhite.withOpacity(0.025),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: WPColors.pink,
      elevation: 0,
      foregroundColor: WPColors.appWhite,
      // Button Shadow Elevation
      highlightElevation: 0,
    ),

    //
    // splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    //

    //
    // elevated Button Theme
    //
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: WPColors.blue,
        foregroundColor: WPColors.appWhite,
        textStyle: const TextStyle(
          fontSize: 18,
          fontFamily: 'SegoeUI',
          package: 'widgets_plus',
        ),
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(ButtonSettings.borderRadius), // <-- Radius
        ),
      ),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: WPColors.fireboxLight,
      selectedItemColor: WPColors.appWhite,
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 13,
      ),
      unselectedItemColor: WPColors.appWhite.withOpacity(0.55),
    ),
  );
}
