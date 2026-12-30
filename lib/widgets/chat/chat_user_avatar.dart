import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../images/wp_network_image.dart';
import 'chat_host_config.dart';
import 'chat_theme.dart';

/// أفاتار المستخدم/المتخصص الموحد في المحادثة
class ChatUserAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? assetPath;
  final String? gender;
  final bool isOnline;
  final double size;
  final double scale;
  final bool isPaid;
  final bool isExpert;
  final bool isVerified;
  final double? borderWidth;
  final double badgeScale;

  const ChatUserAvatar({
    super.key,
    this.imageUrl,
    this.assetPath,
    this.gender,
    this.isOnline = false,
    this.size = 60.0,
    this.scale = 1.0,
    this.isPaid = false,
    this.isExpert = false,
    this.isVerified = false,
    this.borderWidth,
    this.badgeScale = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final host = WPChatHostConfig.instance;

    final String rawImage = (imageUrl != null && imageUrl!.trim().isNotEmpty)
        ? imageUrl!.trim()
        : (assetPath ?? '').trim();
    final String? effectiveGender = gender ?? (isExpert ? 'male' : null);
    final String resolvedPath = host
        .resolveAvatar(
          rawImage,
          gender: effectiveGender,
        )
        .trim();
    final String lowerPath = resolvedPath.toLowerCase();
    final bool isNetwork =
        lowerPath.startsWith('http://') || lowerPath.startsWith('https://');
    final String rawFallback = host.getDefaultAvatarByGender(effectiveGender);
    final String fallbackAsset = rawFallback.startsWith('assets/')
        ? rawFallback
        : ((effectiveGender ?? '').toLowerCase().contains('female') ||
                  (effectiveGender ?? '').contains('أنثى') ||
                  (effectiveGender ?? '').contains('انثى')
              ? 'assets/images/avatar/avatar-girl-blue.jpg'
              : 'assets/images/avatar/avatar-man-blue.jpg');

    final double borderW = borderWidth ?? (1.2 * scale);
    final double innerPadding = borderW <= 0 ? 0.0 : 1.8 * scale;
    final double imageDimension =
        math.max(0.0, size - ((borderW + innerPadding) * 2));

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            padding: EdgeInsets.all(innerPadding),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: isVerified
                  ? [
                      BoxShadow(
                        color: const Color(0xFFD4AF37).withValues(alpha: 0.25),
                        blurRadius: 8 * scale,
                        spreadRadius: 1 * scale,
                      ),
                    ]
                  : null,
            ),
            foregroundDecoration: borderW <= 0
                ? null
                : BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isVerified
                          ? const Color(0xFFD4AF37)
                          : (isExpert || isOnline
                              ? (isDarkMode
                                      ? WPChatColors.darkGoldenPrimary
                                      : WPChatColors.brandTeal)
                                  .withValues(alpha: 0.22)
                              : Colors.grey.withValues(alpha: 0.25)),
                      width: borderW,
                    ),
                  ),
            child: !isNetwork
                ? ClipOval(
                    child: Image.asset(
                      resolvedPath,
                      width: imageDimension,
                      height: imageDimension,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        resolvedPath.contains('administrator')
                            ? 'assets/images/tamanina-color-icon-logo.png'
                            : fallbackAsset,
                        width: imageDimension,
                        height: imageDimension,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Image.asset(
                          fallbackAsset,
                          width: imageDimension,
                          height: imageDimension,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.person_rounded,
                            size: imageDimension * 0.55,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  )
                : WPNetworkImage(
                    imageUrl: resolvedPath,
                    width: imageDimension,
                    height: imageDimension,
                    isCircular: true,
                    placeholder: Container(
                      width: imageDimension,
                      height: imageDimension,
                      color: const Color(0xFFE5E9EC).withValues(alpha: 0.35),
                    ),
                    errorWidget: Image.asset(
                      fallbackAsset,
                      width: imageDimension,
                      height: imageDimension,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.person_rounded,
                        size: imageDimension * 0.55,
                        color: Colors.grey,
                      ),
                    ),
                  ),
          ),
          if (isOnline)
            Positioned(
              bottom: 2 * scale,
              right: 0,
              child: Container(
                width: 22 * scale * badgeScale,
                height: 22 * scale * badgeScale,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDarkMode ? Colors.black : Colors.white,
                    width: 3 * scale * badgeScale,
                  ),
                ),
              ),
            ),
          if (isVerified)
            Positioned(
              top: 2 * scale,
              left: 2 * scale,
              child: Container(
                padding: EdgeInsets.all(0.8 * badgeScale),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 3,
                      offset: Offset(0, 1.5),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.verified_rounded,
                  color: const Color(0xFFD4AF37),
                  size: 17.5 * scale * badgeScale,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// زر إضافة مستخدم دائري
class AddUserButton extends StatelessWidget {
  final double size;
  final VoidCallback onTap;

  const AddUserButton({super.key, this.size = 60.0, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.3),
            width: 2,
          ),
        ),
        child: const Icon(
          Icons.person_add_alt_1_rounded,
          color: Colors.white,
          size: 26,
        ),
      ),
    );
  }
}
