import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({
    super.key,
    this.size = 45.0,
    this.circleColor = WPColors.blue,
    this.iconColor = WPColors.appWhite,
    this.icon = Icons.cruelty_free,
  });

  final double size;
  final Color circleColor;
  final Color iconColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size * 100 / 78.95,
      backgroundColor: circleColor.withValues(alpha: 0.15),
      child: CircleAvatar(
        radius: size,
        backgroundColor: circleColor,
        child: Icon(
          icon,
          size: size * 100 / 81.82,
          color: iconColor,
        ),
      ),
    );
  }
}
