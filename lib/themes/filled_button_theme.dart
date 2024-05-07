import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPFilledButtonTheme {
  // private class
  WPFilledButtonTheme._();

  static MaterialStatePropertyAll<EdgeInsets> paddings =
      const MaterialStatePropertyAll(
    EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 12,
    ),
  );

  static MaterialStateProperty<double?>? elevation =
      const MaterialStatePropertyAll(0);

  static BorderRadiusGeometry borderRadius = BorderRadius.circular(50);

  //
  // Light Filled Button ThemeData
  //
  static FilledButtonThemeData light = FilledButtonThemeData(
    style: ButtonStyle(
      iconColor: const MaterialStatePropertyAll<Color?>(WPColors.fireboxBlack),
      //
      overlayColor: MaterialStatePropertyAll<Color?>(
        Color.lerp(WPColors.fireboxBlack, WPColors.appWhite, 0.7),
      ),
      //
      padding: paddings,
      elevation: elevation,
      backgroundColor: MaterialStatePropertyAll<Color?>(
        Color.lerp(WPColors.fireboxBlack, WPColors.appWhite, 0.97),
      ),
      shape: MaterialStatePropertyAll<OutlinedBorder?>(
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
      shadowColor: const MaterialStatePropertyAll<Color?>(
        Colors.transparent,
      ),
    ),
  );

  //
  //  Dark Filled Button ThemeData
  //
  static FilledButtonThemeData dark = FilledButtonThemeData(
    style: ButtonStyle(
      iconColor: const MaterialStatePropertyAll(WPColors.appWhite),
      //
      overlayColor: MaterialStatePropertyAll<Color?>(
        Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.7),
      ),
      //
      padding: paddings,
      elevation: elevation,
      backgroundColor: MaterialStatePropertyAll<Color?>(
        Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.9),
      ),
      shape: MaterialStatePropertyAll<OutlinedBorder?>(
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
      shadowColor: const MaterialStatePropertyAll<Color?>(
        Colors.transparent,
      ),
    ),
  );
}
