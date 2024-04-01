import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class WPFloatingActionButton extends StatelessWidget {
  WPFloatingActionButton({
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
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return isEnableButton
        ? Container(
            decoration: BoxDecoration(
              border: Border.all(
                  width: 2.5, color: Theme.of(context).scaffoldBackgroundColor),
              borderRadius: BorderRadius.circular(30),
            ),
            child: FloatingActionButton(
              tooltip: 'Increment',
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              onPressed: onPressed,
              child: icon,
            ),
          )
        : const SizedBox.shrink();
  }
}
