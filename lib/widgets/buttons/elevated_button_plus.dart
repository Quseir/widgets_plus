import 'package:flutter/material.dart';
import 'package:widgets_plus/widgets/buttons/enum.button.dart';

class ElevatedButtonPlus extends StatelessWidget {
  ElevatedButtonPlus({
    super.key,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    required this.text,
    required this.onPressed,
    this.heightRatio,
    required this.widthStatus,
  });

  final double? width;
  final double? height;

  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  final String text;
  void Function()? onPressed;

  final double? heightRatio;

  ButtonWidthStatus widthStatus;

  late double WPWidth;
  late double WPAreaWidth;
  late double WPHeight;

  @override
  Widget build(BuildContext context) {
    //
    //
    WPWidth = MediaQuery.of(context).size.width;
    WPAreaWidth = MediaQuery.of(context).size.width - 30 * 2;
    WPHeight = MediaQuery.of(context).size.height;

    //
    //
    double mediaQueryWidth = MediaQuery.of(context).size.width;
    double mediaQueryHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      width: widthStatus == ButtonWidthStatus.normal
          ? null
          : widthStatus == ButtonWidthStatus.newSize
              ? mediaQueryWidth * width!
              : widthStatus == ButtonWidthStatus.infinity
                  ? double.infinity
                  : null,
      //
      height: height ?? mediaQueryHeight * 0.06,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor, foregroundColor: textColor),
        child: Text(
          text,
        ),
      ),
    );
  }
}
