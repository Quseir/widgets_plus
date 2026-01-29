import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';
import 'package:widgets_plus/themes/gradient_theme.dart';

class WPGradientBackground extends StatelessWidget {
  final Widget child;

  const WPGradientBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradientTheme = theme.extension<WPThemeGradient>();

    if (gradientTheme == null) {
      return Container(
        color: theme.scaffoldBackgroundColor,
        child: child,
      );
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            gradientTheme.topColor,
            gradientTheme.bottomColor,
          ],
        ),
      ),
      child: child,
    );
  }
}
