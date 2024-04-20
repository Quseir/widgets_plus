import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/floating_action_button_theme.dart';

import 'bottom_app_bar_theme.dart';
import 'bottom_navigation_bar_theme.dart';
import 'color_scheme.dart';
import 'colors.themes.dart';
import 'elevated_button_theme.dart';
import 'input_decoration_theme.dart';
import 'text_themes.dart';

class Themes {
  Themes._();

  static final light = ThemeData(
    useMaterial3: true,
    package: 'widgets_plus',
    fontFamily: 'SegoeUI',
    brightness: Brightness.light,
    primaryColorLight: WPColors.fireboxLight,
    primaryColor: WPColors.fireboxBlack,
    primaryColorDark: WPColors.fireboxDark,

    //
    // splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    //
    // Light Text Theme
    //
    textTheme: WPTextTheme.light,
    //
    // Light Color Scheme
    //
    colorScheme: WPColorScheme.light,
    //
    // Scaffold Background Color
    //
    scaffoldBackgroundColor: WPColors.appWhite,
    //
    // Bottom AppBar Theme
    //
    bottomAppBarTheme: WPBottomAppBarTheme.light,
    //
    // input Decoration Theme
    //
    inputDecorationTheme: WPInputDecorationTheme.light,
    //
    // floating Action Button Theme
    //
    floatingActionButtonTheme: WPFloatingActionButton.light,
    //
    // Bottom Navigation Bar Theme
    //
    bottomNavigationBarTheme: WPBottomNavigationBarTheme.light,
    //
    // elevated Button Theme
    //
    elevatedButtonTheme: WPElevatedButton.light,
  );

//
//
//
//

  static final dark = ThemeData(
    useMaterial3: true,
    package: 'widgets_plus',
    fontFamily: 'SegoeUI',

    primaryColorLight: WPColors.appWhiteLight,
    primaryColor: WPColors.appWhite,
    primaryColorDark: WPColors.appWhiteDark,

    brightness: Brightness.dark,

    // splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    //
    // Dark Text Theme
    //
    textTheme: WPTextTheme.dark,
    //
    // Dark [colorScheme]
    //
    colorScheme: WPColorScheme.dark,
    //
    // Scaffold Background Color
    //
    scaffoldBackgroundColor: WPColors.fireboxBlack,
    //
    // Bottom AppBar Theme
    //
    bottomAppBarTheme: WPBottomAppBarTheme.dark,
    //
    // input Decoration Theme
    //
    inputDecorationTheme: WPInputDecorationTheme.dark,
    //
    // floating Action Button Theme
    //
    floatingActionButtonTheme: WPFloatingActionButton.dark,
    //
    // elevated Button Theme
    //
    elevatedButtonTheme: WPElevatedButton.dark,
    //
    // bottom Navigation Bar Theme
    //
    bottomNavigationBarTheme: WPBottomNavigationBarTheme.dark,
  );
}
