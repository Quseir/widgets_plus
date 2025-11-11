import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

/// نوع تعداد لمصدر الصورة
enum ImageSource {
  local, // من التطبيق
  network, // من الإنترنت
}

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
    this.imageSource = ImageSource.local,
    this.placeholder,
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
  final ImageSource imageSource;
  final String? placeholder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: <Widget>[
          _buildMainAvatar(),
          _buildOnlineIndicator(context),
          _buildEditIndicator(context),
        ],
      ),
    );
  }

  /// بناء الصورة الرئيسية مع حدود القصة إذا لزم الأمر
  Widget _buildMainAvatar() {
    return isStory == true
        ? Container(
            width: size / 100 * 96.10,
            height: size / 100 * 96.10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                width: size / 100 * 2.8,
                color: storyColor,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(3.0),
              child: GestureDetector(
                onTap: onTap,
                child: Container(
                  width: size / 100 * 90.90,
                  height: size / 100 * 90.90,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AvatarColors.gray,
                  ),
                  child: _buildImageWidget(),
                ),
              ),
            ),
          )
        : Padding(
            padding: const EdgeInsets.all(3.0),
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                width: size / 100 * 93.51,
                height: size / 100 * 93.51,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AvatarColors.gray,
                ),
                child: _buildImageWidget(),
              ),
            ),
          );
  }

  /// بناء مؤشر الحالة (أونلاين)
  Widget _buildOnlineIndicator(BuildContext context) {
    return isOnline == true && isEdit == false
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
                ),
              ),
            ),
          )
        : const SizedBox.shrink();
  }

  /// بناء مؤشر التعديل
  Widget _buildEditIndicator(BuildContext context) {
    return isEdit == true && isOnline == false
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
        : const SizedBox.shrink();
  }

  /// دالة مساعدة لإنشاء Widget الصورة مع دعم placeholder و error handling
  Widget _buildImageWidget() {
    if (imageSource == ImageSource.network) {
      return placeholder != null
          ? _buildNetworkImageWithPlaceholder()
          : _buildNetworkImage();
    } else {
      return _buildLocalImage();
    }
  }

  /// بناء صورة الشبكة مع placeholder
  Widget _buildNetworkImageWithPlaceholder() {
    return ClipOval(
      child: FadeInImage(
        placeholder: AssetImage(placeholder!),
        image: NetworkImage(image),
        fit: BoxFit.cover,
        width: size,
        height: size,
        imageErrorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
      ),
    );
  }

  /// بناء صورة الشبكة بدون placeholder
  Widget _buildNetworkImage() {
    return ClipOval(
      child: Image.network(
        image,
        fit: BoxFit.cover,
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
      ),
    );
  }

  /// بناء صورة محلية
  Widget _buildLocalImage() {
    return ClipOval(
      child: Image.asset(
        image,
        fit: BoxFit.cover,
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
      ),
    );
  }

  /// بناء ويدجت الخطأ عند فشل تحميل الصورة
  Widget _buildErrorWidget() {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AvatarColors.gray,
      ),
      child: Icon(Icons.error, color: Colors.red, size: size * 0.3),
    );
  }
}



/*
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
    this.placeholder, // صورة placeholder اختيارية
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
  final ImageSource imageSource;
  final String? placeholder; // إضافة متغير placeholder اختياري

  @override
  Widget build(BuildContext context) {
    // دالة مساعدة لإنشاء Widget الصورة مع دعم placeholder و error handling
    Widget buildImageWidget() {
      if (imageSource == ImageSource.network) {
        // إذا كان هناك placeholder
        if (placeholder != null) {
          return ClipOval(
            child: FadeInImage(
              placeholder: AssetImage(placeholder!),
              image: NetworkImage(image),
              fit: BoxFit.cover,
              width: size,
              height: size,
              imageErrorBuilder: (context, error, stackTrace) {
                return Container(
                  width: size,
                  height: size,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AvatarColors.gray,
                  ),
                  child: Icon(Icons.error, color: Colors.red, size: size * 0.3),
                );
              },
            ),
          );
        } else {
          // بدون placeholder
          return ClipOval(
            child: Image.network(
              image,
              fit: BoxFit.cover,
              width: size,
              height: size,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: size,
                  height: size,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AvatarColors.gray,
                  ),
                  child: Icon(Icons.error, color: Colors.red, size: size * 0.3),
                );
              },
            ),
          );
        }
      } else {
        // صورة محلية
        return ClipOval(
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            width: size,
            height: size,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: size,
                height: size,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AvatarColors.gray,
                ),
                child: Icon(Icons.error, color: Colors.red, size: size * 0.3),
              );
            },
          ),
        );
      }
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
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: GestureDetector(
                      onTap: onTap,
                      child: Container(
                        width: size / 100 * 90.90,
                        height: size / 100 * 90.90,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AvatarColors.gray,
                        ),
                        child: buildImageWidget(),
                      ),
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      width: size / 100 * 93.51,
                      height: size / 100 * 93.51,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AvatarColors.gray,
                      ),
                      child: buildImageWidget(),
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
                      ),
                    ),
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
*/