import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class WPNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;
  final bool isCircular;
  final double borderRadius;

  const WPNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
    this.isCircular = false,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    final lower = imageUrl.trim().toLowerCase();
    if (lower.isEmpty ||
        (!lower.startsWith('http://') && !lower.startsWith('https://'))) {
      return placeholder ?? _buildErrorWidget();
    }

    final int? resolvedMemCacheWidth =
        (width != null && width!.isFinite && width! > 0)
            ? (width! * 3).round().clamp(1, 4096)
            : null;
    final int? resolvedMemCacheHeight =
        (height != null && height!.isFinite && height! > 0)
            ? (height! * 3).round().clamp(1, 4096)
            : null;

    Widget image = CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      memCacheWidth: resolvedMemCacheWidth,
      memCacheHeight: resolvedMemCacheHeight,
      fit: fit,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholderFadeInDuration: Duration.zero,
      placeholder: (context, url) => placeholder ?? _buildPlaceholder(),
      errorWidget: (context, url, error) =>
          errorWidget ?? placeholder ?? _buildErrorWidget(),
    );

    if (isCircular) {
      return ClipOval(child: image);
    }

    if (borderRadius > 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: image,
      );
    }

    return image;
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    final double iconSize = (width != null && width!.isFinite && width! > 0)
        ? (width! * 0.4).clamp(12.0, 48.0)
        : 24.0;
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          color: Colors.grey[400],
          size: iconSize,
        ),
      ),
    );
  }
}
