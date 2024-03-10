import 'package:flutter/material.dart';
import 'package:widgets_plus/settings/button.settings.dart';
import 'package:widgets_plus/settings/textfield.settings.dart';

import 'colors.themes.dart';

class Themes {
  static final light = ThemeData(
    package: 'widgets_plus',
    fontFamily: 'SegoeUI',

    primaryColor: Colors.green,
    brightness: Brightness.light,

    // Background Color
    scaffoldBackgroundColor: ColorsThemes.appWhite,
    appBarTheme: const AppBarTheme(
      color: ColorsThemes.appWhite,
      foregroundColor: ColorsThemes.grey6,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: ColorsThemes.veryDarkGray,
      ),
      displayMedium: TextStyle(
        color: ColorsThemes.veryDarkGray1,
      ),
      displaySmall: TextStyle(
        color: ColorsThemes.veryDarkGray1,
      ),
    ),

    // textfield, textformfield
// Theme.of(context).textTheme.displayMedium,
    inputDecorationTheme: const InputDecorationTheme(
      alignLabelWithHint: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      labelStyle: TextStyle(
        fontSize: 23,
        color: ColorsThemes.grey4,
        decorationThickness: 60,
      ),
      // hint
      hintStyle: TextStyle(
        // hint font size
        fontSize: 20.0,
        // hint color
        color: ColorsThemes.grey4,
        fontWeight: FontWeight.normal,
      ),
      // border
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: ColorsThemes.gray,
        ),
      ),
      // disabled Border
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: ColorsThemes.gray,
        ),
      ),
      // enabled border
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          //
          color: ColorsThemes.gray,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      // focused border
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          color: ColorsThemes.blue,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(
            TextFieldSettings.borderRadius,
          ),
        ),
      ),
      // error Border
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthMedium,
          color: ColorsThemes.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      errorStyle: TextStyle(
        color: ColorsThemes.pink,
      ),
      // focused Error Border
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: TextFieldSettings.borderSideWidthLarge,
          color: ColorsThemes.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(
          TextFieldSettings.borderRadius,
        )),
      ),
      counterStyle: TextStyle(
        color: ColorsThemes.grey4,
      ),
      errorMaxLines: 1,
      fillColor: ColorsThemes.veryLightWhite,
      filled: true,
    ),

// elevated Button Theme

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorsThemes.blue,
        foregroundColor: ColorsThemes.appWhite,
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

  static final dark = ThemeData(
    primaryColor: Colors.red,
    brightness: Brightness.dark,
    inputDecorationTheme: const InputDecorationTheme(
      fillColor: Colors.white10,
      filled: true,
      focusColor: Colors.amberAccent,
    ),
  );
}
