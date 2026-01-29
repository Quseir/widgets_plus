import 'package:flutter/material.dart';
import 'package:widgets_plus/settings/textfield.settings.dart';

import 'colors.themes.dart';

class WPInputDecorationTheme {
  // private class
  WPInputDecorationTheme._();

  //
  // Light Input Decoration Theme
  //
  static final light = InputDecorationTheme(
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
    fillColor: Color.lerp(WPColors.fireboxBlack, WPColors.appWhite, 0.97),
  );

  //
  // Drak Input Decoration Theme
  //
  static final dark = InputDecorationTheme(
    //
    alignLabelWithHint: true,
    //
    contentPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
    //
    labelStyle: TextStyle(
      fontSize: 23,
      color: WPColors.appWhite.withValues(alpha: 0.8),
      decorationThickness: 60,
    ),

    // hint
    hintStyle: TextStyle(
      // hint font size
      fontSize: 20.0,
      // hint color
      color: WPColors.appWhite.withValues(alpha: 0.3),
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
        color: WPColors.appWhite.withValues(alpha: 0.3),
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
        color: WPColors.appWhite.withValues(alpha: 0.3),
      ),
    ),
    // enabled border
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
        width: TextFieldSettings.borderSideWidthMedium,
        //
        color: WPColors.appWhite.withValues(alpha: 0.3),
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

    fillColor: Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.97),
  );
}
