import 'package:flutter/material.dart';
import 'chat_bubble.dart';
import 'chat_host_config.dart';
import 'chat_theme.dart';
import 'chat_user_avatar.dart';

/// ودجت فرعي معزول تماماً لعرض مؤشر الكتابة التفاعلي في المحادثة
class TypingIndicatorBubble extends StatefulWidget {
  final String? avatarUrl;
  final String? assetPath;
  final String? assetLogoPath;
  final String? senderName;
  final Color? senderNameColor;
  final String? text;
  final String? customStatusText;
  final String? gender;
  final bool isExpert;
  final bool isVerified;
  final bool isPaid;
  final String time;

  const TypingIndicatorBubble({
    super.key,
    this.avatarUrl,
    this.assetPath,
    this.assetLogoPath,
    this.senderName,
    this.senderNameColor,
    this.text,
    this.customStatusText,
    this.gender,
    this.isExpert = false,
    this.isVerified = false,
    this.isPaid = false,
    this.time = 'الآن',
  });

  @override
  State<TypingIndicatorBubble> createState() => _TypingIndicatorBubbleState();
}

class _TypingIndicatorBubbleState extends State<TypingIndicatorBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildDot(int index) {
    final double beginDelay = index * 0.18;
    final double endDelay = beginDelay + 0.55;

    final Animation<double> bounceAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: -5.0).chain(
          CurveTween(curve: Curves.easeOutQuad),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -5.0, end: 0.0).chain(
          CurveTween(curve: Curves.easeInQuad),
        ),
        weight: 50,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          beginDelay.clamp(0.0, 1.0),
          endDelay.clamp(0.0, 1.0),
          curve: Curves.linear,
        ),
      ),
    );

    return AnimatedBuilder(
      animation: bounceAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, bounceAnimation.value),
          child: Container(
            width: 5.5,
            height: 5.5,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).brightness == Brightness.dark
                  ? WPChatColors.darkGoldenPrimary
                  : WPChatColors.brandTeal,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final host = WPChatHostConfig.instance;

    final String? resolvedAvatar =
        (widget.avatarUrl != null && widget.avatarUrl!.trim().isNotEmpty)
            ? host.resolveAvatar(widget.avatarUrl, gender: widget.gender)
            : null;
    final String? effectiveAsset = widget.assetLogoPath ??
        widget.assetPath ??
        ((resolvedAvatar != null && !resolvedAvatar.startsWith('http'))
            ? resolvedAvatar
            : null);

    final String? effectiveUrl =
        (resolvedAvatar != null && resolvedAvatar.startsWith('http'))
            ? resolvedAvatar
            : null;

    final String statusText = widget.customStatusText?.isNotEmpty == true
        ? widget.customStatusText!
        : (widget.text?.isNotEmpty == true ? widget.text! : 'يكتب الآن');

    final Color effectiveNameColor = isDark
        ? (widget.senderNameColor != null &&
                widget.senderNameColor!.computeLuminance() >= 0.25
            ? widget.senderNameColor!
            : WPChatColors.darkChampagneBright)
        : (widget.senderNameColor ?? WPChatColors.brandDeepTeal);

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ChatUserAvatar(
                imageUrl: effectiveUrl,
                assetPath: effectiveAsset ??
                    ((effectiveUrl == null)
                        ? host.getDefaultAvatarByGender(widget.gender)
                        : null),
                gender: widget.gender,
                size: 48,
                borderWidth: 1.0,
                isPaid: widget.isPaid,
                isExpert: widget.isExpert,
                isVerified: false,
              ),
              const SizedBox(height: 3),
              Text(
                widget.time,
                style: TextStyle(
                  fontSize: 10.5,
                  color:
                      isDark ? WPChatColors.darkTextSecondary : Colors.grey[600],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(width: 6),
          Flexible(
            child: CustomPaint(
              painter: WhatsAppBubblePainter(
                isMe: false,
                color: isDark ? WPChatColors.darkCardSurface : Colors.white,
                borderColor: isDark ? WPChatColors.darkBorder : null,
                isPaid: widget.isPaid,
                showShadow: !isDark,
              ),
              child: IntrinsicWidth(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.sizeOf(context).width * 0.81,
                    minWidth: 60,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.senderName != null &&
                          widget.senderName!.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 2.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  widget.senderName!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: effectiveNameColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                              if (widget.isVerified) ...[
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.verified_rounded,
                                  color: isDark
                                      ? const Color(0xFFFFD54F)
                                      : const Color(0xFFD4AF37),
                                  size: 15,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              statusText,
                              style: TextStyle(
                                fontSize: 13.5,
                                color: isDark
                                    ? const Color(0xFF81D4FA)
                                    : const Color(0xFF2C6B80),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildDot(0),
                              _buildDot(1),
                              _buildDot(2),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
