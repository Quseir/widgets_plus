import 'dart:math';

import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/colors/main.colors.dart';

class AvatarWithName extends StatelessWidget {
  const AvatarWithName({
    super.key,
    this.isStory = true,
    this.isOnline = true,
    this.size = 77,
    this.storyColor = Colors.blue,
    this.storyBorderwidth = 2.5,
    this.onlineColor = Colors.green,
    required this.image,
    this.heightBetweenImageAndName = 5,
    this.name = 'Anonymouse',
    this.styleName,
    this.nameSize,
    this.nameColor = WPColors.fireboxBlack,
  });

  final bool isStory;
  final bool isOnline;
  final String image;
  final double size;
  final double heightBetweenImageAndName;
  final String name;
  final Color storyColor;
  final double storyBorderwidth;
  final double? nameSize;
  final Color nameColor;
  final Color onlineColor;
  final TextStyle? styleName;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          // 77
          width: size,
          height: size,
          child: Stack(
            children: <Widget>[
              isStory
                  ? Container(
                      // 74
                      width: size / 100 * 96.10,
                      height: size / 100 * 96.10,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: size / 100 * 2.8,
                            color: storyColor,
                          )),
                      child: Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: Container(
                          // 70
                          width: size / 100 * 90.90,
                          height: size / 100 * 90.90,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(image),
                              fit: BoxFit.cover,
                            ),
                            shape: BoxShape.circle,
                            color: AvatarColors.gray,
                          ),
                        ),
                      ),
                    )

                  // No Story
                  : Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: Container(
                        // 72
                        width: size / 100 * 93.51,
                        height: size / 100 * 93.51,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(image),
                            fit: BoxFit.cover,
                          ),
                          shape: BoxShape.circle,
                          color: AvatarColors.gray,
                        ),
                      ),
                    ),

              // online
              isOnline
                  ? Positioned(
                      // bottom: 8,
                      // left: 56.5,
                      bottom: 8,
                      left: size / 100 * 70.13,
                      child: Container(
                        width: size / 100 * 25.97,
                        height: size / 100 * 25.97,
                        decoration: BoxDecoration(
                            color: AvatarColors.onLine,
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: size / 100 * 2.8,
                              color: AvatarColors.white,
                            )),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
        SizedBox(height: heightBetweenImageAndName),
        SizedBox(
          width: size,
          child: Text(
            name,
            style: Theme.of(context).textTheme.titleSmall!.merge(
                  TextStyle(
                      fontSize: nameSize != null
                          ? nameSize! / 100 * 18.18
                          : size / 100 * 18.18,
                      overflow: TextOverflow.ellipsis,
                      color: nameColor),
                ),
          ),
        ),
      ],
    );
  }
}
