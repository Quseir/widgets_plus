import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:widgets_plus/widgets/images/wp_network_image.dart';

/// رسام مسار وحلقة الطاقة حول الأفاتار الفردي الموحد (نقية بدون اعتماديات خارجية).
class WPEnergyRingPainter extends CustomPainter {
  final int permille;
  final Color trackColor;
  final Color activeColor;
  final double strokeWidth;

  const WPEnergyRingPainter({
    required this.permille,
    required this.trackColor,
    required this.activeColor,
    this.strokeWidth = 2.4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (size.width - strokeWidth) / 2;
    if (radius <= 0) return;

    final Paint trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..isAntiAlias = true;
    canvas.drawCircle(center, radius, trackPaint);

    if (permille > 0) {
      const double startAngle = math.pi / 4;
      final double sweepAngle =
          (permille.clamp(0, 1000) / 1000.0) * 2 * math.pi;
      final Rect circleRect = Rect.fromCircle(center: center, radius: radius);
      final Paint activePaint = Paint()
        ..shader = const SweepGradient(
          startAngle: 0.0,
          endAngle: 2 * math.pi,
          colors: [
            Color(0xFF609EF3),
            Color(0xFFD884CF),
            Color(0xFFFF944D),
            Color(0xFFE58BB8),
            Color(0xFF609EF3),
          ],
          stops: [0.0, 0.32, 0.66, 0.85, 1.0],
          transform: GradientRotation(startAngle),
        ).createShader(circleRect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;
      canvas.drawArc(
        circleRect,
        startAngle,
        sweepAngle,
        false,
        activePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant WPEnergyRingPainter oldDelegate) {
    return oldDelegate.permille != permille ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// ويدجت الأفاتار الفردي الموحد (Pure UI) المشترك بين تطبيقي طمأنينة ولوحة التحكم.
class WPUnifiedSingleAvatar extends StatelessWidget {
  static const double _cos45 = 0.7071067811865476;

  final String imageUrl;
  final String? fallbackAsset;
  final double size;
  final double strokeWidth;
  final double gap;
  final bool showEnergyRing;
  final int permille;
  final Color trackColor;
  final Color activeColor;
  final Color? borderColor;
  final double borderWidth;
  final List<BoxShadow>? boxShadow;
  final bool isOnline;
  final Color onlineColor;
  final Gradient? onlineGradient;
  final double? onlineDotSize;
  final Widget? onlineIndicatorOverride;
  final bool isVerified;
  final double? badgeSize;
  final Widget? topLeftBadgeOverride;
  final bool isSkeleton;
  final Color? badgeSurfaceColor;
  final Color? badgeBorderColor;
  final VoidCallback? onTap;

  const WPUnifiedSingleAvatar({
    super.key,
    required this.imageUrl,
    this.fallbackAsset,
    required this.size,
    this.strokeWidth = 2.4,
    this.gap = 3.0,
    this.showEnergyRing = true,
    this.permille = 0,
    this.trackColor = const Color(0xFFE2DBCA),
    this.activeColor = const Color(0xFF6B8E23),
    this.borderColor,
    this.borderWidth = 1.5,
    this.boxShadow,
    this.isOnline = false,
    this.onlineColor = const Color(0xFF4CAF50),
    this.onlineGradient,
    this.onlineDotSize,
    this.onlineIndicatorOverride,
    this.isVerified = false,
    this.badgeSize,
    this.topLeftBadgeOverride,
    this.isSkeleton = false,
    this.badgeSurfaceColor,
    this.badgeBorderColor,
    this.onTap,
  });

  static double ringCornerOffset({
    required double outerSize,
    required double strokeWidth,
    required double itemSize,
  }) {
    final double radius = (outerSize - strokeWidth) / 2.0;
    return (outerSize / 2.0) - (radius * _cos45) - (itemSize / 2.0);
  }

  Widget _buildImage(double innerSize) {
    final trimmed = imageUrl.trim();
    final lower = trimmed.toLowerCase();
    final bool isNetwork =
        lower.startsWith('http://') || lower.startsWith('https://');
    final Widget fallbackWidget = (fallbackAsset != null &&
            fallbackAsset!.trim().isNotEmpty)
        ? Image.asset(
            fallbackAsset!,
            width: innerSize,
            height: innerSize,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _iconFallback(innerSize),
          )
        : _iconFallback(innerSize);

    if (isNetwork) {
      return WPNetworkImage(
        imageUrl: trimmed,
        width: innerSize,
        height: innerSize,
        isCircular: false,
        borderRadius: 0,
        fit: BoxFit.cover,
        placeholder: Container(
          width: innerSize,
          height: innerSize,
          color: const Color(0xFFE5E9EC).withValues(alpha: 0.35),
        ),
        errorWidget: fallbackWidget,
      );
    }

    if (trimmed.isEmpty) {
      return fallbackWidget;
    }

    return Image.asset(
      trimmed,
      width: innerSize,
      height: innerSize,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallbackWidget,
    );
  }

  Widget _iconFallback(double innerSize) {
    return Container(
      width: innerSize,
      height: innerSize,
      color: const Color(0xFFE5E9EC),
      alignment: Alignment.center,
      child: Icon(
        Icons.person_rounded,
        size: innerSize * 0.52,
        color: const Color(0xFF8FA3AE),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final double effectiveStroke = showEnergyRing ? strokeWidth : 0.0;
    final double effectiveGap = showEnergyRing ? gap : 0.0;
    final double innerSize = math.max(
      12.0,
      size - (2 * effectiveStroke) - (2 * effectiveGap),
    );

    final double effectiveDotSize = onlineDotSize ?? (size * 0.20).clamp(11.0, 18.0);
    final double effectiveBadgeSize = badgeSize ?? (size * 0.24).clamp(14.0, 22.0);

    final double dotOffset = showEnergyRing
        ? ringCornerOffset(
            outerSize: size,
            strokeWidth: effectiveStroke,
            itemSize: effectiveDotSize,
          )
        : 0.0;
    final double badgeOffset = showEnergyRing
        ? ringCornerOffset(
            outerSize: size,
            strokeWidth: effectiveStroke,
            itemSize: effectiveBadgeSize,
          )
        : 0.0;

    final Color effectiveBadgeBg = badgeSurfaceColor ??
        (isDarkMode ? const Color(0xFF1D1D1E) : Colors.white);
    final Color effectiveDotBorder =
        badgeBorderColor ?? Theme.of(context).scaffoldBackgroundColor;

    final Widget coreCircle = ClipOval(
      child: SizedBox(
        width: innerSize,
        height: innerSize,
        child: _buildImage(innerSize),
      ),
    );

    final Widget? topLeftBadge = !isSkeleton
        ? (topLeftBadgeOverride ??
            (isVerified
                ? Container(
                    padding: const EdgeInsets.all(1.5),
                    decoration: BoxDecoration(
                      color: effectiveBadgeBg,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.verified_rounded,
                      color: const Color(0xFFD4AF37),
                      size: effectiveBadgeSize,
                    ),
                  )
                : null))
        : null;

    final Widget? bottomRightDot = (!isSkeleton && isOnline)
        ? (onlineIndicatorOverride ??
            Container(
              width: effectiveDotSize,
              height: effectiveDotSize,
              decoration: BoxDecoration(
                gradient: onlineGradient,
                color: onlineGradient == null ? onlineColor : null,
                shape: BoxShape.circle,
                border: Border.all(
                  color: effectiveDotBorder,
                  width: 2.0,
                ),
              ),
            ))
        : null;

    final Widget avatarStack = SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (showEnergyRing)
            RepaintBoundary(
              child: CustomPaint(
                size: Size(size, size),
                painter: WPEnergyRingPainter(
                  permille: isSkeleton ? 0 : permille,
                  trackColor: trackColor,
                  activeColor: activeColor,
                  strokeWidth: effectiveStroke,
                ),
              ),
            ),
          if (!showEnergyRing && (borderColor != null || boxShadow != null))
            Container(
              width: innerSize,
              height: innerSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: boxShadow,
              ),
              foregroundDecoration: borderColor != null
                  ? BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: borderColor!,
                        width: borderWidth,
                      ),
                    )
                  : null,
              child: coreCircle,
            )
          else
            coreCircle,
          if (topLeftBadge != null)
            Positioned(
              top: badgeOffset,
              left: badgeOffset,
              child: topLeftBadge,
            ),
          if (bottomRightDot != null)
            Positioned(
              bottom: dotOffset,
              right: dotOffset,
              child: bottomRightDot,
            ),
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: avatarStack);
    }
    return avatarStack;
  }
}
