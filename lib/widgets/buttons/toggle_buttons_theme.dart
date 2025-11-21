import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class WPToggleButtonsTheme {
  // private class
  WPToggleButtonsTheme._();

  //
  // Light ToggleButtons ThemeData
  //
  static ToggleButtonsThemeData light = ToggleButtonsThemeData(
    // عندما يكون الزر غير محدد (الوضع الفاتح)
    color: WPColors.fireboxBlack, // لون النص غير المحدد
    // عندما يكون الزر محدد (الوضع المظلم مفعل)
    selectedColor: WPColors.appWhite, // لون النص المحدد
    fillColor: WPColors.fireboxBlack, // لون خلفية الزر المحدد
    borderColor: WPColors.fireboxBlack, // لون الحدود العام
    selectedBorderColor: WPColors.fireboxBlack, // لون حدود الزر المحدد
    borderRadius: BorderRadius.circular(10), // زوايا دائرية (اختياري)
    textStyle: const TextStyle(
      color: WPColors.fireboxBlack, // لون النص الافتراضي
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
    constraints: const BoxConstraints(
      minWidth: 100,
      minHeight: 40,
    ),
  );

  //
  // Dark ToggleButtons ThemeData
  //
  static ToggleButtonsThemeData dark = ToggleButtonsThemeData(
    // عندما يكون الزر غير محدد (الوضع المظلم)
    color: WPColors.appWhite, // لون النص غير المحدد
    // عندما يكون الزر محدد (الوضع الفاتح مفعل)
    selectedColor: WPColors.fireboxBlack, // لون النص المحدد
    fillColor: WPColors.appWhite, // لون خلفية الزر المحدد
    borderColor: WPColors.darkBlackGray, // لون الحدود العام
    selectedBorderColor: WPColors.appWhite, // لون حدود الزر المحدد
    borderRadius: BorderRadius.circular(10), // زوايا دائرية (اختياري)
    textStyle: const TextStyle(
      color: WPColors.appWhite, // لون النص الافتراضي
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
    constraints: const BoxConstraints(
      minWidth: 100,
      minHeight: 40,
    ),
  );
}
