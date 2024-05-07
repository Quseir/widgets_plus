import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class WPFloatingActionButton extends StatelessWidget {
  const WPFloatingActionButton({
    super.key,
    this.isEnableButton = false,
    this.onPressed,
    this.icon = const Icon(
      Icons.add,
      size: 28,
      color: WPColors.veryLightWhite,
    ),
  });

  final bool isEnableButton;
  final Widget icon;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return isEnableButton
        ? FloatingActionButton(
            tooltip: 'Increment',
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            onPressed: onPressed,
            child: icon,
          )
        : const SizedBox.shrink();
  }
}
