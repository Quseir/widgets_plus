import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPFilledButtonTheme {
  // private class
  WPFilledButtonTheme._();

  static WidgetStatePropertyAll<EdgeInsets> paddings =
      const WidgetStatePropertyAll(
    EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 12,
    ),
  );

  static WidgetStateProperty<double?>? elevation =
      const WidgetStatePropertyAll(0);

  static BorderRadiusGeometry borderRadius = BorderRadius.circular(50);

  //
  // Light Filled Button ThemeData
  //
  static FilledButtonThemeData light = FilledButtonThemeData(
    style: ButtonStyle(
      iconColor: const WidgetStatePropertyAll<Color?>(WPColors.fireboxBlack),
      //
      overlayColor: WidgetStatePropertyAll<Color?>(
        Color.lerp(WPColors.fireboxBlack, WPColors.appWhite, 0.7),
      ),
      //
      padding: paddings,
      elevation: elevation,
      backgroundColor: WidgetStatePropertyAll<Color?>(
        Color.lerp(WPColors.fireboxBlack, WPColors.appWhite, 0.97),
      ),
      shape: WidgetStatePropertyAll<OutlinedBorder?>(
        RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(
              width: 1,
              // strokeAlign: 5,
              color: HSLColor.fromColor(WPColors.fireboxBlack)
                  .withLightness(0.93)
                  .toColor()),
        ),
      ),
      shadowColor: const WidgetStatePropertyAll<Color?>(
        Colors.transparent,
      ),
    ),
  );

  //
  //  Dark Filled Button ThemeData
  //
  static FilledButtonThemeData dark = FilledButtonThemeData(
    style: ButtonStyle(
      iconColor: const WidgetStatePropertyAll(WPColors.appWhite),
      //
      overlayColor: WidgetStatePropertyAll<Color?>(
        Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.7),
      ),
      //
      padding: paddings,
      elevation: elevation,
      backgroundColor: WidgetStatePropertyAll<Color?>(
        Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.9),
      ),
      shape: WidgetStatePropertyAll<OutlinedBorder?>(
        RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(
              width: 1,
              // strokeAlign: 5,
              color: HSLColor.fromColor(WPColors.appWhite)
                  .withLightness(0.25)
                  .toColor()),
        ),
      ),
      shadowColor: const WidgetStatePropertyAll<Color?>(
        Colors.transparent,
      ),
    ),
  );
}
