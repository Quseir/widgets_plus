import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/main.colors.dart';
import 'package:widgets_plus/widgets/avatar/avatar_without_name.avatar.dart';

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
    this.nameColor,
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
  final Color? nameColor;
  final Color onlineColor;
  final TextStyle? styleName;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        //
        //
        //
        AvatarWithoutName(
          isStory: true,
          image: image,
          isOnline: isOnline,
          onlineColor: onlineColor,
          size: size,
          storyBorderwidth: storyBorderwidth,
          storyColor: storyColor,
        ),
        //
        //
        //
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
                    color: nameColor ?? Theme.of(context).primaryColor,
                  ),
                ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
