import 'package:flutter/material.dart';
import 'package:widgets_plus/constants/images.constant.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class WPIconImageButtonMessage extends StatefulWidget {
  const WPIconImageButtonMessage({
    super.key,
    this.size = 25,
    this.background = WPColors.appWhite,
    this.borderWidth = 1,
    this.iconColor = WPColors.fireboxBlack,
    this.iconSize = 20,
    this.likeOnTap,
    this.loveOnTap,
    this.hahaOnTap,
    this.wawOnTap,
    this.careOnTap,
    this.sadOnTap,
    this.angryOnTap,
    //
    this.onTapUp,
  });

  final double size;
  final Color background;
  final double borderWidth;
  final Color iconColor;
  final double iconSize;

  final void Function()? likeOnTap;
  final void Function()? loveOnTap;
  final void Function()? hahaOnTap;
  final void Function()? wawOnTap;
  final void Function()? careOnTap;
  final void Function()? sadOnTap;
  final void Function()? angryOnTap;
  //
  final void Function(TapUpDetails)? onTapUp;

  @override
  State<WPIconImageButtonMessage> createState() =>
      _WPIconImageButtonMessageState();
}

class _WPIconImageButtonMessageState extends State<WPIconImageButtonMessage> {
  //
  //
  //
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.all(
          Radius.circular(50.0),
        ),
        border: Border.all(
          color: widget.iconColor.withValues(alpha: 0.15),
          width: widget.borderWidth,
        ),
        //
        // Box Shadow
        //
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.3),
            spreadRadius: 0.03,
            blurRadius: 5,
            offset: const Offset(0, 0.05), // changes position of shadow
          ),
        ],
      ),
      //
      //
      //
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
          runSpacing: 5,
          spacing: 5,
          children: [
            iconEmoji(widget.likeOnTap, ImagesConst.likeEmoji),
            iconEmoji(widget.loveOnTap, ImagesConst.loveEmoji),
            iconEmoji(widget.hahaOnTap, ImagesConst.hahaEmoji),
            iconEmoji(widget.wawOnTap, ImagesConst.wawEmoji),
            iconEmoji(widget.careOnTap, ImagesConst.careEmoji),
            iconEmoji(widget.sadOnTap, ImagesConst.sadEmoji),
            iconEmoji(widget.angryOnTap, ImagesConst.angryEmoji),
          ],
        ),
      ),
    );
  }

  Container iconEmoji(void Function()? onTap, String emojiImage) {
    return Container(
      height: widget.size,
      decoration: const BoxDecoration(
        color: WPColors.appWhite,
        borderRadius: BorderRadius.all(
          Radius.circular(50.0),
        ),
        // border: Border.all(
        //   color: widget.iconColor.withOpacity(0.15),
        //   width: widget.borderWidth,
        // ),
      ),
      child: GestureDetector(
        onTap: onTap,
        onTapUp: widget.onTapUp,
        child: Image.asset(
          emojiImage,
          errorBuilder: (_, __, ___) => Icon(
            Icons.emoji_emotions_outlined,
            size: widget.iconSize,
            color: widget.iconColor,
          ),
        ),
      ),
    );
  }
}

// likeOnTap loveOnTap hahaOnTap wawOnTap careOnTap sadOnTap angryOnTap
