import 'package:flutter/material.dart';
import 'avatar_without_name.avatar.dart';

class AvatarWithName extends StatelessWidget {
  const AvatarWithName({
    super.key,
    this.isStory = false,
    this.isOnline = false,
    this.isEdit = false,
    this.size = 77,
    this.storyColor = Colors.blue,
    this.storyBorderwidth = 2.5,
    this.onlineColor = Colors.green,
    required this.image,
    this.heightBetweenImageAndName = 5,
    this.name = 'Continue forever until death',
    this.styleName,
    this.nameSize,
    this.nameColor,
    this.maxWidthName = 1,
    this.onTap,
    this.fontWeight = FontWeight.normal,
    this.imageSource = ImageSource.local, // إضافة الخاصية الجديدة
  });

  final bool isStory;
  final bool isOnline;
  final bool isEdit;
  final void Function()? onTap;
  final String image;
  final double size;
  final double heightBetweenImageAndName;
  final String name;
  final Color storyColor;
  final double storyBorderwidth;
  final double? nameSize;
  final FontWeight? fontWeight;
  final double maxWidthName;
  final Color? nameColor;
  final Color onlineColor;
  final TextStyle? styleName;
  final ImageSource imageSource; // مصدر الصورة

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AvatarWithoutName(
          image: image,
          isStory: isStory,
          isOnline: isOnline,
          isEdit: isEdit,
          onlineColor: onlineColor,
          size: size,
          storyBorderwidth: storyBorderwidth,
          storyColor: storyColor,
          onTap: onTap,
          imageSource: imageSource, // تمرير الخاصية الجديدة
        ),
        SizedBox(height: heightBetweenImageAndName),
        SizedBox(
          width: size * maxWidthName,
          child: GestureDetector(
            onTap: onTap,
            child: Text(
              name,
              style: Theme.of(context).textTheme.titleMedium!.merge(
                    TextStyle(
                      fontSize: nameSize != null
                          ? nameSize! / 100 * 19
                          : size / 100 * 19,
                      fontWeight: fontWeight,
                      overflow: TextOverflow.ellipsis,
                      color: nameColor ?? Theme.of(context).primaryColor,
                    ),
                  ),
              textAlign: TextAlign.center,
              maxLines: 1,
            ),
          ),
        ),
      ],
    );
  }
}
