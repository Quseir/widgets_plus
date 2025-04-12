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
    this.imageSource = ImageSource.local, // القيمة الافتراضية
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
  final ImageSource imageSource; // مصدر الصورة

  @override
  Widget build(BuildContext context) {
    // دالة مساعدة لإنشاء ImageProvider المناسب
    ImageProvider getImageProvider() {
      return imageSource == ImageSource.network
          ? NetworkImage(image)
          : AssetImage(image) as ImageProvider;
    }

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: <Widget>[
          isStory == true
              ? Container(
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
                    child: GestureDetector(
                      onTap: onTap,
                      child: Container(
                        width: size / 100 * 90.90,
                        height: size / 100 * 90.90,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image:
                                getImageProvider(), // استخدام الدالة المساعدة
                            fit: BoxFit.cover,
                          ),
                          shape: BoxShape.circle,
                          color: AvatarColors.gray,
                        ),
                      ),
                    ),
                  ),
                )
              // No Story
              : Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      width: size / 100 * 93.51,
                      height: size / 100 * 93.51,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: getImageProvider(), // استخدام الدالة المساعدة
                          fit: BoxFit.cover,
                        ),
                        shape: BoxShape.circle,
                        color: AvatarColors.gray,
                      ),
                    ),
                  ),
                ),

          // online
          isOnline == true && isEdit == false
              ? Positioned(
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
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

// نوع تعداد لمصدر الصورة
enum ImageSource {
  local, // من التطبيق
  network, // من الإنترنت
}
