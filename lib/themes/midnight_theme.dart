import 'package:flutter/material.dart';
import 'package:widgets_plus/settings/button.settings.dart';
import 'package:widgets_plus/settings/textfield.settings.dart';

/// Midnight theme, third style for طمأنينة.
///
/// Colours only: every value below is the colour of the page
/// https://tamanina.app/demo/tamanina-app-style.html put into the project's
/// existing dark theme structure. Fonts (`SegoeUI`), radii
/// ([ButtonSettings.borderRadius], [TextFieldSettings.borderRadius]),
/// border widths ([TextFieldSettings.borderSideWidth*]), paddings, sizes,
/// elevations and component shapes are the ones the package already uses.
/// Nothing else is restyled.
///
/// Self contained: this file imports only the package's own settings files.
class WPMidnightColors {
  // private class
  WPMidnightColors._();

  // ---------------------------------------------------------------------
  // The page's :root custom properties, hex for hex.
  // ---------------------------------------------------------------------
  /// `--ink:#061114` (body background, scaffold)
  static const Color ink = Color(0xFF061114);

  /// `--ink-2:#0A1C21` (second near black)
  static const Color ink2 = Color(0xFF0A1C21);

  /// `--teal:#215C6E` (radial glow / gradient source)
  static const Color teal = Color(0xFF215C6E);

  /// `--teal-2:#12333C` (deep teal surface)
  static const Color teal2 = Color(0xFF12333C);

  /// `--gold:#BFA376` (accent: kicker, prices, borders, step numbers)
  static const Color gold = Color(0xFFBFA376);

  /// `--cream:#E6DECC` (primary text, primary button fill)
  static const Color cream = Color(0xFFE6DECC);

  /// `--muted:rgba(230,222,204,.64)` (body copy, lead, card text)
  static const Color muted = Color(0xA3E6DECC);

  /// `--line:rgba(191,163,118,.16)` (all hairline borders)
  static const Color line = Color(0x29BFA376);

  // ---------------------------------------------------------------------
  // Other literals read off the page's rules.
  // ---------------------------------------------------------------------

  /// `.bubble.out` gradient top `#F1EADA`
  static const Color creamHigh = Color(0xFFF1EADA);

  /// `.btn-primary` text colour `#08201F`
  static const Color onCream = Color(0xFF08201F);

  /// `.bubble.out` text colour `#0A2429`
  static const Color onCreamAlt = Color(0xFF0A2429);

  /// `.bubble.in` gradient `#153A45` -> `#10303A`
  static const Color bubbleInTop = Color(0xFF153A45);
  static const Color bubbleInBottom = Color(0xFF10303A);

  /// `.bubble.out .ticks` green `#2C7A6B`
  static const Color success = Color(0xFF2C7A6B);

  /// The page has no warning colour; gold is its only attention colour.
  static const Color warning = gold;

  /// The page has no error colour. Kept from the project so error text stays
  /// legible on the dark ground.
  static const Color error = Color(0xFFE8594B);

  // ---------------------------------------------------------------------
  // Derived surfaces (same colours, different opacity).
  // ---------------------------------------------------------------------

  /// Elevated surface (sheets, popups, dialogs): `--ink-2`.
  static const Color surface = ink2;

  /// Card fill: the page's `.card` gradient top
  /// `linear-gradient(rgba(33,92,110,.26), rgba(33,92,110,.07))` flattened over
  /// `--ink`, because a Flutter [Card] takes one colour, not a gradient.
  /// 0.26 * #215C6E over 0.74 * #061114 = #0D242B.
  static const Color cardSurface = Color(0xFF0D242B);

  /// Nav bar / snackbar surface: `--teal-2`.
  static const Color surfaceElevated = teal2;

  /// `.eyebrow` fill `rgba(191,163,118,.06)`
  static const Color goldWash = Color(0x0FBFA376);

  /// `.card .ico` fill `rgba(191,163,118,.10)`
  static const Color goldWashStrong = Color(0x1ABFA376);

  /// `.btn-ghost` border `rgba(191,163,118,.45)`
  static const Color goldBorderStrong = Color(0x73BFA376);

  /// `.site-head` background `rgba(6,17,20,.82)`
  static const Color inkVeil = Color(0xD1061114);

  /// `.hero-note` / `.final .tiny` `rgba(230,222,204,.45)`
  static const Color mutedFaint = Color(0x73E6DECC);
}

/// Colour scheme of the midnight theme. Same slots as [WPColorScheme.dark].
class WPMidnightColorScheme {
  // private class
  WPMidnightColorScheme._();

  static const ColorScheme dark = ColorScheme(
    primary: WPMidnightColors.cream,
    onPrimary: WPMidnightColors.onCream,
    secondary: WPMidnightColors.gold,
    onSecondary: WPMidnightColors.onCream,
    error: WPMidnightColors.error,
    onError: WPMidnightColors.ink,
    surface: WPMidnightColors.ink,
    onSurface: WPMidnightColors.cream,
    brightness: Brightness.dark,
  );
}

/// Text theme of the midnight theme. Sizes, weights and the font family are
/// the project's; only the colour changes (white -> cream).
class WPMidnightTextTheme {
  // private class
  WPMidnightTextTheme._();

  static final dark = const TextTheme().copyWith(
    displayLarge: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    displayMedium: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    displaySmall: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    headlineLarge: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    headlineMedium: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    headlineSmall: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    titleLarge: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    titleMedium: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    titleSmall: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    bodyLarge: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    bodyMedium: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    labelLarge: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    labelMedium: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
    labelSmall: const TextStyle(
      color: WPMidnightColors.cream,
      fontWeight: FontWeight.normal,
    ),
  );
}

/// Input decoration of the midnight theme. Padding, radius and border widths
/// come from [TextFieldSettings]; only colours change.
class WPMidnightInputDecorationTheme {
  // private class
  WPMidnightInputDecorationTheme._();

  static const dark = InputDecorationTheme(
    alignLabelWithHint: true,
    contentPadding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
    labelStyle: TextStyle(
      fontSize: 23,
      color: WPMidnightColors.muted,
      decorationThickness: 60,
    ),
    hintStyle: TextStyle(
      fontSize: 20.0,
      color: WPMidnightColors.mutedFaint,
      fontWeight: FontWeight.normal,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(TextFieldSettings.borderRadius),
      ),
      borderSide: BorderSide(
        width: TextFieldSettings.borderSideWidthMedium,
        color: WPMidnightColors.line,
      ),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(TextFieldSettings.borderRadius),
      ),
      borderSide: BorderSide(
        width: TextFieldSettings.borderSideWidthMedium,
        color: WPMidnightColors.line,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
        width: TextFieldSettings.borderSideWidthMedium,
        color: WPMidnightColors.line,
      ),
      borderRadius: BorderRadius.all(
        Radius.circular(TextFieldSettings.borderRadius),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(
        width: TextFieldSettings.borderSideWidthMedium,
        color: WPMidnightColors.gold,
      ),
      borderRadius: BorderRadius.all(
        Radius.circular(TextFieldSettings.borderRadius),
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(
        width: TextFieldSettings.borderSideWidthMedium,
        color: WPMidnightColors.error,
      ),
      borderRadius: BorderRadius.all(
        Radius.circular(TextFieldSettings.borderRadius),
      ),
    ),
    errorStyle: TextStyle(
      color: WPMidnightColors.error,
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(
        width: TextFieldSettings.borderSideWidthLarge,
        color: WPMidnightColors.error,
      ),
      borderRadius: BorderRadius.all(
        Radius.circular(TextFieldSettings.borderRadius),
      ),
    ),
    counterStyle: TextStyle(
      color: WPMidnightColors.muted,
    ),
    errorMaxLines: 1,
    fillColor: Color(0x06E6DECC),
  );
}

/// Bottom app bar of the midnight theme. Colour only.
class WPMidnightBottomAppBarTheme {
  // private class
  WPMidnightBottomAppBarTheme._();

  static const dark = BottomAppBarThemeData(
    color: WPMidnightColors.ink,
  );
}

/// Bottom navigation bar of the midnight theme. Sizes and weights unchanged.
class WPMidnightBottomNavigationBarTheme {
  // private class
  WPMidnightBottomNavigationBarTheme._();

  static const BottomNavigationBarThemeData dark = BottomNavigationBarThemeData(
    backgroundColor: WPMidnightColors.teal2,
    selectedItemColor: WPMidnightColors.cream,
    elevation: 0,
    selectedLabelStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 13,
    ),
    unselectedLabelStyle: TextStyle(
      fontSize: 13,
    ),
    unselectedItemColor: WPMidnightColors.muted,
  );
}

/// Elevated button of the midnight theme: the page's primary button colours
/// (cream fill, #08201F label) on the project's [ButtonSettings.borderRadius].
class WPMidnightElevatedButton {
  // private class
  WPMidnightElevatedButton._();

  static ElevatedButtonThemeData dark = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: WPMidnightColors.cream,
      foregroundColor: WPMidnightColors.onCream,
      textStyle: const TextStyle(
        fontSize: 18,
        fontFamily: 'SegoeUI',
        package: 'widgets_plus',
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ButtonSettings.borderRadius),
      ),
    ),
  );
}

/// Filled button of the midnight theme. Radius, padding, elevation and the
/// lerp ratios are the project's; only the colours lerp cream <-> ink now.
class WPMidnightFilledButtonTheme {
  // private class
  WPMidnightFilledButtonTheme._();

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

  static FilledButtonThemeData dark = FilledButtonThemeData(
    style: ButtonStyle(
      iconColor: const WidgetStatePropertyAll<Color?>(WPMidnightColors.cream),
      overlayColor: WidgetStatePropertyAll<Color?>(
        Color.lerp(WPMidnightColors.cream, WPMidnightColors.ink, 0.7),
      ),
      padding: paddings,
      elevation: elevation,
      backgroundColor: WidgetStatePropertyAll<Color?>(
        Color.lerp(WPMidnightColors.cream, WPMidnightColors.ink, 0.9),
      ),
      shape: WidgetStatePropertyAll<OutlinedBorder?>(
        RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(
            width: 1,
            color: HSLColor.fromColor(WPMidnightColors.cream)
                .withLightness(0.25)
                .toColor(),
          ),
        ),
      ),
      shadowColor: const WidgetStatePropertyAll<Color?>(
        Colors.transparent,
      ),
    ),
  );
}

/// Icon button of the midnight theme. Opacities kept as in the project.
class WPMidnightIconButtonTheme {
  // private class
  WPMidnightIconButtonTheme._();

  static IconButtonThemeData dark = IconButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.all<Color>(
        WPMidnightColors.cream.withValues(alpha: 0.25),
      ),
      iconColor: WidgetStateProperty.all<Color>(
        WPMidnightColors.cream,
      ),
      overlayColor: WidgetStateProperty.all<Color>(
        WPMidnightColors.cream.withValues(alpha: 0.25),
      ),
    ),
  );
}

/// Floating action button of the midnight theme: gold instead of pink.
class WPMidnightFloatingActionButton {
  // private class
  WPMidnightFloatingActionButton._();

  static const dark = FloatingActionButtonThemeData(
    backgroundColor: WPMidnightColors.gold,
    elevation: 0,
    foregroundColor: WPMidnightColors.onCream,
    highlightElevation: 0,
  );
}

/// Badge of the midnight theme. Size and padding unchanged.
class WPMidnightBadgeThemeData {
  // private class
  WPMidnightBadgeThemeData._();

  static const dark = BadgeThemeData(
    textColor: WPMidnightColors.cream,
    backgroundColor: WPMidnightColors.error,
    offset: Offset.zero,
    alignment: Alignment.topRight,
    textStyle: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.bold,
    ),
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 1),
    largeSize: 20,
  );
}

/// Divider of the midnight theme. Thickness unchanged (1.5).
class WPMidnightDividerTheme {
  // private class
  WPMidnightDividerTheme._();

  static DividerThemeData dark = DividerThemeData(
    color: Color.lerp(WPMidnightColors.cream, WPMidnightColors.ink, 0.8),
    thickness: 1.5,
  );
}

/// Chat bubble colours for the two sides.
///
/// The package's [ItemMesseges] already takes two gradient lists; these are the
/// page's two bubble treatments with the same gradient direction and the same
/// corner radii the widget draws. Text colours are colours only, meant to be
/// merged onto the theme's existing styles, so sizes and family stay put.
class WPMidnightChatBubbles {
  // private class
  WPMidnightChatBubbles._();

  /// The other side (`.bubble.in`): deep teal gradient, cream text.
  /// Pass to `ItemMesseges(userMessegeColors: ...)`.
  static const List<Color> userMessegeColors = [
    WPMidnightColors.bubbleInTop,
    WPMidnightColors.bubbleInBottom,
  ];

  /// Me (`.bubble.out`): cream gradient, `#0A2429` text.
  /// Pass to `ItemMesseges(meMessegeColors: ...)`.
  static const List<Color> meMessegeColors = [
    WPMidnightColors.creamHigh,
    WPMidnightColors.cream,
  ];

  /// Text of the other side's bubble.
  static const Color userTextColor = WPMidnightColors.cream;

  /// Text of my bubble.
  static const Color meTextColor = WPMidnightColors.onCreamAlt;

  /// `.bubble.in .meta` `rgba(230,222,204,.5)`.
  static const Color userMetaTextColor = Color(0x80E6DECC);

  /// `.bubble.out .meta` `rgba(10,36,41,.45)`.
  static const Color meMetaTextColor = Color(0x730A2429);

  /// `.bubble.in` border `rgba(191,163,118,.2)`.
  static const Color userBorderColor = Color(0x33BFA376);

  /// The project's message text style, recoloured for the side it is on.
  static TextStyle textStyle(BuildContext context, {required bool isMe}) {
    return Theme.of(context).textTheme.titleMedium!.copyWith(
          color: isMe ? meTextColor : userTextColor,
        );
  }
}

/// The midnight theme itself, built the way [Themes.dark] is built.
class WPMidnightTheme {
  // private class
  WPMidnightTheme._();

  static final theme = ThemeData(
    useMaterial3: true,
    package: 'widgets_plus',
    fontFamily: 'SegoeUI',

    primaryColorLight: WPMidnightColors.creamHigh,
    primaryColor: WPMidnightColors.cream,
    primaryColorDark: WPMidnightColors.gold,

    brightness: Brightness.dark,

    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,

    textTheme: WPMidnightTextTheme.dark,
    colorScheme: WPMidnightColorScheme.dark,

    scaffoldBackgroundColor: WPMidnightColors.ink,

    // components the package already themes: same shape, new colours
    bottomAppBarTheme: WPMidnightBottomAppBarTheme.dark,
    inputDecorationTheme: WPMidnightInputDecorationTheme.dark,
    floatingActionButtonTheme: WPMidnightFloatingActionButton.dark,
    bottomNavigationBarTheme: WPMidnightBottomNavigationBarTheme.dark,
    elevatedButtonTheme: WPMidnightElevatedButton.dark,
    iconButtonTheme: WPMidnightIconButtonTheme.dark,
    badgeTheme: WPMidnightBadgeThemeData.dark,
    filledButtonTheme: WPMidnightFilledButtonTheme.dark,
    dividerTheme: WPMidnightDividerTheme.dark,

    // components the package leaves to Material defaults: colours only, so
    // their shape, elevation and padding stay whatever the framework does
    iconTheme: const IconThemeData(color: WPMidnightColors.cream),
    appBarTheme: const AppBarTheme(
      backgroundColor: WPMidnightColors.ink,
      foregroundColor: WPMidnightColors.cream,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: WPMidnightColors.cream),
    ),
    cardTheme: const CardThemeData(
      color: WPMidnightColors.cardSurface,
      surfaceTintColor: Colors.transparent,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: WPMidnightColors.surface,
      surfaceTintColor: Colors.transparent,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: WPMidnightColors.surface,
      surfaceTintColor: Colors.transparent,
    ),
    popupMenuTheme: const PopupMenuThemeData(
      color: WPMidnightColors.surface,
      surfaceTintColor: Colors.transparent,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: WPMidnightColors.surfaceElevated,
      contentTextStyle: TextStyle(color: WPMidnightColors.cream),
      actionTextColor: WPMidnightColors.gold,
    ),
    chipTheme: const ChipThemeData(
      backgroundColor: WPMidnightColors.goldWash,
      selectedColor: WPMidnightColors.goldWashStrong,
      disabledColor: WPMidnightColors.goldWash,
      side: BorderSide(color: WPMidnightColors.line),
      deleteIconColor: WPMidnightColors.muted,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: WPMidnightColors.gold,
      selectionColor: WPMidnightColors.goldBorderStrong,
      selectionHandleColor: WPMidnightColors.gold,
    ),
  );
}
