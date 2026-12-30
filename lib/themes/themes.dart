import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/expansion_tile_theme.dart'
    show WPExpansionTileTheme;
import 'package:widgets_plus/widgets/buttons/toggle_buttons_theme.dart';
import 'package:widgets_plus/themes/gradient_theme.dart';

import 'badge_theme.dart';
import 'bottom_app_bar_theme.dart';
import 'bottom_navigation_bar_theme.dart';
import 'color_scheme.dart';
import 'colors.themes.dart';
import 'divider_theme.dart';
import 'elevated_button_theme.dart';
import 'filled_button_theme.dart';
import 'floating_action_button_theme.dart';
import 'icon_button_theme.dart';
import 'input_decoration_theme.dart';
import 'text_themes.dart';

class Themes {
  Themes._();

  static final light = ThemeData(
    useMaterial3: true,
    // package: 'widgets_plus',
    fontFamily: 'DINNextLTArabicRegular',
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
    textTheme: WPTextTheme.light.apply(
      fontFamily: 'DINNextLTArabicRegular',
    ),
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
    // bottomAppBarTheme: WPBottomAppBarTheme.light,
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
    // Elevated Button Theme
    //
    elevatedButtonTheme: WPElevatedButton.light,
    //
    // Icon Button Theme
    //
    iconButtonTheme: WPIconButtonTheme.light,
    //
    // Badge Theme
    //
    badgeTheme: WPBadgeThemeData.light,
    //
    // Button Theme
    //
    // buttonTheme: WPButtonTheme.light,

    //
    // Filled Button Theme
    //
    filledButtonTheme: WPFilledButtonTheme.light,
    //
    // Divider Theme
    //
    dividerTheme: WPDividerTheme.light,
    //
    // Expansion Tile Theme
    expansionTileTheme: WPExpansionTileTheme.light,
    //
    // Toggle Button Theme
    toggleButtonsTheme: WPToggleButtonsTheme.light,
    extensions: const [
      WPThemeGradient(
        topColor: WPColors.appWhite,
        bottomColor: WPColors.greyApp,
      ),
    ],
  );

//
//
//
//

  static final dark = ThemeData(
    useMaterial3: true,
    // package: 'widgets_plus',
    fontFamily: 'DINNextLTArabicRegular',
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
    textTheme: WPTextTheme.dark.apply(
      fontFamily: 'DINNextLTArabicRegular',
    ),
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
    //
    // Icon Button Theme
    //
    iconButtonTheme: WPIconButtonTheme.dark,
    //
    // Badge Theme
    //
    badgeTheme: WPBadgeThemeData.dark,
    //
    // Button Theme
    //
    // buttonTheme: WPButtonTheme.dark,

    //
    // Filled Button Theme
    //
    filledButtonTheme: WPFilledButtonTheme.dark,
    //
    // Divider Theme
    //
    dividerTheme: WPDividerTheme.dark,
    //
    // Expansion Tile Theme
    expansionTileTheme: WPExpansionTileTheme.dark,
    //
    // Toggle Button Theme
    toggleButtonsTheme: WPToggleButtonsTheme.dark,
    extensions: const [
      WPThemeGradient(
        topColor: WPColors.fireboxBlack,
        bottomColor: WPColors.fireboxDark,
      ),
    ],
  );

  static final labanita = dark.copyWith(
    brightness: Brightness.light,
    primaryColorLight: WPColors.labanitaPrimary.withValues(alpha: 0.7),
    primaryColor: WPColors.labanitaPrimary,
    primaryColorDark: WPColors.labanitaPrimary,
    scaffoldBackgroundColor: WPColors.labanitaBackground,
    cardColor: WPColors.labanitaCardBackground,
    colorScheme: WPColorScheme.labanita,
    textTheme: WPTextTheme.light.apply(
      fontFamily: 'DINNextLTArabicRegular',
      bodyColor: WPColors.labanitaText,
      displayColor: WPColors.labanitaText,
    ),
    bottomNavigationBarTheme: WPBottomNavigationBarTheme.labanita,
    cardTheme: CardThemeData(
      elevation: 4,
      shadowColor: WPColors.labanitaShadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: WPColors.labanitaBorder),
      ),
    ),
    extensions: [
      const WPThemeGradient(
        topColor: WPColors.labanitaGradientTop,
        bottomColor: WPColors.labanitaGradientBottom,
      ),
    ],
  );

  static final burgundy = dark.copyWith(
    primaryColorLight: WPColors.deepBurgundy,
    primaryColor: WPColors.deepBurgundy,
    primaryColorDark: WPColors.deepBurgundy1,
    scaffoldBackgroundColor: WPColors.charcoalBlack,
    colorScheme: WPColorScheme.burgundy,
    // نص يتبع الثيم الداكن الأصلي مع تغيير اللون فقط في الـ ColorScheme
  );
}
