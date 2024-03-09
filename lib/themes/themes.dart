import 'package:flutter/material.dart';

import 'colors.themes.dart';

class Themes {
  static final light = ThemeData(
    primaryColor: Colors.green,
    brightness: Brightness.light,

    // Background Color
    scaffoldBackgroundColor: ColorsThemes.appWhite,

    appBarTheme: const AppBarTheme(
      color: ColorsThemes.appWhite,
      foregroundColor: ColorsThemes.veryDarkGray1,
    ),

    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: ColorsThemes.veryDarkGray1,
      ),
      displayMedium: TextStyle(
        color: ColorsThemes.veryDarkGray1,
      ),
      displaySmall: TextStyle(
        color: ColorsThemes.veryDarkGray1,
      ),
    ),

    fontFamily: 'SegoeUI',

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
        borderRadius: BorderRadius.all(Radius.circular(20)),
        borderSide: BorderSide(
          width: 1.5,
          //
          color: ColorsThemes.gray,
        ),
      ),
      // disabled Border
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        borderSide: BorderSide(
          width: 1.5,
          //
          color: ColorsThemes.gray,
        ),
      ),
      // enabled border
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 1.5,
          //
          color: ColorsThemes.gray,
        ),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      // focused border
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 1.5,
          color: ColorsThemes.blue,
        ),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      // error Border
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 1.5,
          color: ColorsThemes.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      errorStyle: TextStyle(
        color: ColorsThemes.pink,
      ),
      // focused Error Border
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 2,
          color: ColorsThemes.pink,
        ),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      counterStyle: TextStyle(
        color: ColorsThemes.grey4,
      ),
      errorMaxLines: 1,
      fillColor: ColorsThemes.veryLightWhite,
      filled: true,
    ),
  );

  static final dark = ThemeData(
    primaryColor: Colors.red,
    brightness: Brightness.dark,
    inputDecorationTheme: const InputDecorationTheme(
        fillColor: Colors.white10,
        filled: true,
        focusColor: Colors.amberAccent),
  );
}
