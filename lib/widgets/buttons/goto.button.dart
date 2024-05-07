import 'package:flutter/material.dart';
import 'package:widgets_plus/extensions/dark_mode.extension.dart';

import 'package:widgets_plus/themes/colors.themes.dart';

import '../../widgets_plus.dart';
import 'enum.button.dart';

class WPGotoButton extends StatefulWidget {
  const WPGotoButton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    required this.text,
    required this.onTap,
    this.widthStatus = ButtonWidthStatus.normal,
    this.prefixIcon = Icons.brightness_1_outlined,
    this.suffixIcon = Icons.arrow_forward_ios_rounded,
    this.prefixIconSize = 30.0,
    this.suffixIconSize = 24.0,
    this.lightColor = Colors.blue,
    this.darkColor = Colors.blue,
    this.textLightColor = WPColors.greyApp,
    this.textDarkColor = WPColors.fireboxBlack,
  });

  final Color lightColor;
  final Color darkColor;

  final Color textLightColor;
  final Color textDarkColor;

  final double? width;
  final double? height;

  final double? borderRadius;

  final String text;
  final void Function()? onTap;

  final ButtonWidthStatus widthStatus;

  final IconData prefixIcon;
  final IconData suffixIcon;

  final double prefixIconSize;
  final double suffixIconSize;

  @override
  State<WPGotoButton> createState() => _WPGotoButtonState();
}

class _WPGotoButtonState extends State<WPGotoButton> {
  bool isOnTapDown = false;
  int num = 0;

  @override
  Widget build(BuildContext context) {
    //
    double mediaQueryWidth = MediaQuery.of(context).size.width;
    double mediaQueryHeight = MediaQuery.of(context).size.height;
    double padding = (mediaQueryWidth / 100) * 5;

    return SizedBox(
      width: widget.widthStatus == ButtonWidthStatus.normal
          ? wpAreaWidth
          : widget.widthStatus == ButtonWidthStatus.newSize
              ? widget.width
              : widget.widthStatus == ButtonWidthStatus.infinity
                  ? double.infinity
                  : null,
      //
      height: widget.height ?? mediaQueryHeight * 0.06,
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (a) {
          setState(() {
            isOnTapDown = true;
          });
        },
        onTapUp: (s) {
          setState(() {
            isOnTapDown = false;
          });
        },
        onTapCancel: () {
          setState(() {
            isOnTapDown = false;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: padding),
          decoration: BoxDecoration(
            //
            // Shadow
            //
            boxShadow: [
              BoxShadow(
                color: widget.lightColor.withOpacity(0.02),
                spreadRadius: 0.1,
                blurRadius: 0.1,
                offset: const Offset(0, 0.5), // changes position of shadow
              ),
            ],
            //
            // Border
            //
            border: Border.all(
              // width: 1,
              color: widget.lightColor.withOpacity(0.05),
            ),
            //
            // Border Radius
            //
            borderRadius: BorderRadius.circular(25),
            color: context.isDarkMode == false
                ? isOnTapDown == true
                    ? Colors.blue
                    : widget.lightColor.withOpacity(0.01)
                : isOnTapDown == false
                    ? Theme.of(context).primaryColor.withOpacity(0.07)
                    : widget.lightColor,

//
//
//
// linear-gradient(272.21deg,#e63887 36.73%,#f78560 96.93%)
            // gradient: const LinearGradient(
            //   begin: Alignment.topRight,
            //   end: Alignment.bottomLeft,
            //   stops: [
            //     0.1,
            //     0.9,
            //   ],
            //   colors: [
            //     Color(0xffe63887),
            //     Color(0xfff78560),
            //   ],
            // ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    widget.prefixIcon,
                    size: widget.prefixIconSize,
                    color: isOnTapDown == true
                        ? widget.textLightColor
                        : Theme.of(context).primaryColor,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    widget.text,
                    style: isOnTapDown == true
                        ? Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(color: widget.textLightColor)
                        : Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(color: Theme.of(context).primaryColor),
                  ),
                ],
              ),
              Icon(
                widget.suffixIcon,
                size: widget.suffixIconSize,
                color: isOnTapDown == true
                    ? WPColors.greyApp
                    : Theme.of(context).primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
