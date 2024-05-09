import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class AvatarWithoutName extends StatelessWidget {
  const AvatarWithoutName({
    super.key,
    this.isStory,
    this.isOnline,
    this.isEdit,
    this.onTap,
    this.size = 77,
    this.storyColor = Colors.blue,
    this.storyBorderwidth = 2.5,
    this.onlineColor = Colors.green,
    required this.image,
    this.onLineBorderColor,
  });

  final bool? isStory;
  final bool? isOnline;
  final bool? isEdit;

  final void Function()? onTap;
  final String image;
  final double size;
  final Color storyColor;
  final Color? onLineBorderColor;
  final double storyBorderwidth;
  final Color onlineColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // 77
      width: size,
      height: size,
      child: Stack(
        children: <Widget>[
          isStory == true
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
          isOnline == true && isEdit == false
              ? Positioned(
                  // bottom: 8,
                  // left: 56.5,
                  bottom: 8,
                  left: size / 100 * 70.13,
                  child: Container(
                    width: size / 100 * 25.97,
                    height: size / 100 * 25.97,
                    decoration: BoxDecoration(
                        color: onlineColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: size / 100 * 2.8,
                          color: onLineBorderColor ??
                              Theme.of(context).scaffoldBackgroundColor,
                        )),
                  ),
                )
              : const SizedBox.shrink(),

          // isEdit
          isEdit == true && isOnline == false
              ? Positioned(
                  bottom: 8,
                  left: size / 100 * 70.13,
                  child: GestureDetector(
                    child: GestureDetector(
                      //
                      onTap: onTap,

                      child: Container(
                        width: size / 100 * 28,
                        height: size / 100 * 28,
                        decoration: BoxDecoration(
                          color: WPColors.grey2,
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: size / 100 * 2.8,
                            color: onLineBorderColor ??
                                Theme.of(context).scaffoldBackgroundColor,
                          ),
                        ),
                        child: Icon(
                          Icons.edit,
                          size: size / 100 * 18,
                          color: WPColors.fireboxBlack,
                        ),
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
