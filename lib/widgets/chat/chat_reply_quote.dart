import 'package:flutter/material.dart';
import 'chat_host_config.dart';
import 'chat_theme.dart';
import 'chat_user_avatar.dart';

/// رسام ذيل فقاعة الرد (مثل فقاعة رسائل المحادثة)
class ReplyBubbleWithTailPainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final double radius;
  final double tailWidth;
  final double tailHeight;
  final bool hasShadow;

  final bool isRtl;

  ReplyBubbleWithTailPainter({
    this.color = Colors.white,
    Color? borderColor,
    this.radius = 9.0,
    this.tailWidth = 6.0,
    this.tailHeight = 9.0,
    this.hasShadow = true,
    this.isRtl = true,
  }) : borderColor = borderColor ?? Colors.black.withValues(alpha: 0.08);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final path = Path();
    final double right = size.width;
    const double left = 0.0;
    const double top = 0.0;
    final double bottom = size.height;

    if (isRtl) {
      final double bodyRight = right - tailWidth;
      path.moveTo(left + radius, top);
      path.lineTo(bodyRight, top);
      path.lineTo(right, top + 2.5);
      path.lineTo(bodyRight, top + tailHeight + 1.0);
      path.lineTo(bodyRight, bottom - radius);
      path.quadraticBezierTo(bodyRight, bottom, bodyRight - radius, bottom);
      path.lineTo(left + radius, bottom);
      path.quadraticBezierTo(left, bottom, left, bottom - radius);
      path.lineTo(left, top + radius);
      path.quadraticBezierTo(left, top, left + radius, top);
    } else {
      final double bodyLeft = left + tailWidth;
      path.moveTo(right - radius, top);
      path.lineTo(bodyLeft, top);
      path.lineTo(left, top + 2.5);
      path.lineTo(bodyLeft, top + tailHeight + 1.0);
      path.lineTo(bodyLeft, bottom - radius);
      path.quadraticBezierTo(bodyLeft, bottom, bodyLeft + radius, bottom);
      path.lineTo(right - radius, bottom);
      path.quadraticBezierTo(right, bottom, right, bottom - radius);
      path.lineTo(right, top + radius);
      path.quadraticBezierTo(right, top, right - radius, top);
    }
    path.close();

    if (hasShadow) {
      canvas.drawShadow(
        path.shift(const Offset(0, 0.6)),
        Colors.black.withValues(alpha: 0.04),
        2.0,
        false,
      );
    }

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, fillPaint);

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant ReplyBubbleWithTailPainter oldDelegate) =>
      color != oldDelegate.color ||
      borderColor != oldDelegate.borderColor ||
      isRtl != oldDelegate.isRtl ||
      hasShadow != oldDelegate.hasShadow ||
      radius != oldDelegate.radius ||
      tailWidth != oldDelegate.tailWidth ||
      tailHeight != oldDelegate.tailHeight;
}

/// ودجت موحد وعصري لفقاعة اقتباس الرد على الرسالة (Unified Modern Chat Reply Quote)
class ChatReplyQuote extends StatelessWidget {
  final Map<String, dynamic> repliedTo;
  final bool isMe;
  final VoidCallback? onTap;
  final VoidCallback? onClose;
  final bool isPreview;
  final String? replierName;

  const ChatReplyQuote({
    super.key,
    required this.repliedTo,
    this.isMe = false,
    this.onTap,
    this.onClose,
    this.isPreview = false,
    this.replierName,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final host = WPChatHostConfig.instance;
    final Map? replyMeta =
        repliedTo['metadata'] is Map ? repliedTo['metadata'] as Map : null;

    // 1. تحديد هوية صاحب الرسالة المقتبسة واسمه
    final bool isRepliedMe = repliedTo['isMe'] == true;
    bool isTruthy(dynamic v) =>
        v == true || v == 1 || v == '1' || v == 'true';
    final bool isAnonymousQuote = isTruthy(repliedTo['isAnonymous']) ||
        isTruthy(repliedTo['is_anonymous']) ||
        isTruthy(replyMeta?['is_anonymous']) ||
        isTruthy(replyMeta?['isAnonymous']) ||
        repliedTo['senderName'] == 'مجهول الهوية';

    String senderName = 'مشارك';
    if (isRepliedMe) {
      senderName = 'أنت';
    } else if (isAnonymousQuote) {
      senderName = 'مجهول الهوية';
    } else {
      final rawName = repliedTo['senderName'] ??
          repliedTo['sender_name'] ??
          repliedTo['name'];
      if (rawName != null && rawName.toString().trim().isNotEmpty) {
        senderName = host.formatParticipantShortName(rawName.toString().trim());
      } else if (repliedTo['sender_role'] == 'user' ||
          repliedTo['isClientMessage'] == true) {
        senderName = 'صاحب الاستشارة';
      } else if (repliedTo['sender_role'] == 'expert' ||
          repliedTo['isExpert'] == true) {
        senderName = 'المتخصص';
      }
    }

    // 2. تحديد صفة الراسل (ذهبي للمتخصص / بترولي لصاحب الاستشارة والمشرف لشريط الإشارة الجانبي)
    final String senderRole =
        (repliedTo['sender_role'] ?? repliedTo['sender_type'] ?? '').toString();
    final bool isSupervisor = repliedTo['isSupervisor'] == true ||
        senderRole == 'supervisor' ||
        senderRole == 'admin' ||
        repliedTo['senderName'] == 'المشرف الإداري' ||
        repliedTo['senderName'] == 'إدارة طمأنينة';

    final bool isExpert = !isSupervisor &&
        repliedTo['isClientMessage'] != true &&
        (repliedTo['isExpert'] == true || senderRole == 'expert');

    final bool isClient = !isSupervisor &&
        !isExpert &&
        (repliedTo['isClientMessage'] == true ||
            senderRole == 'user' ||
            senderRole == 'client' ||
            (repliedTo['senderName']?.toString().contains('صاحب الاستشارة') ==
                true));

    final Color indicatorColor = isDark
        ? (isRepliedMe
            ? WPChatColors.darkChampagneBright
            : (isSupervisor
                ? WPChatColors.darkGoldenPrimary
                : (isExpert
                    ? WPChatColors.darkChampagneBright
                    : (isClient
                        ? WPChatColors.darkGoldenPrimary
                        : WPChatColors.darkChampagneBright))))
        : (isRepliedMe
            ? WPChatColors.brandDeepTeal
            : (isSupervisor
                ? WPChatColors.brandTeal
                : (isExpert
                    ? const Color(0xFFC7AB7C)
                    : (isClient
                        ? WPChatColors.brandDeepTeal
                        : const Color(0xFFC7AB7C)))));

    // 3. استخراج ومعالجة أفاتار الشخص الذي تم الرد عليه
    final String? rawAvatar = isAnonymousQuote
        ? null
        : (repliedTo['senderAvatarUrl'] ??
                repliedTo['avatar'] ??
                repliedTo['imageUrl'])
            ?.toString()
            .trim();

    final String? rawAsset = isAnonymousQuote
        ? host.anonymousAvatar
        : (isSupervisor
            ? host.adminAvatar
            : (repliedTo['senderAssetPath'] ?? repliedTo['assetPath'])
                ?.toString()
                .trim());

    final String? rawGender =
        (repliedTo['senderGender'] ?? repliedTo['gender'])?.toString().trim();

    final bool isRepliedPaid = !isAnonymousQuote && repliedTo['isPaid'] == true;
    final bool isRepliedVerified = !isAnonymousQuote &&
        (isSupervisor ||
            repliedTo['isVerified'] == true ||
            repliedTo['is_verified'] == true ||
            (replyMeta != null && replyMeta['is_verified'] == true));

    final String? normalizedAvatar = (rawAvatar != null && rawAvatar.isNotEmpty)
        ? host.resolveAvatar(rawAvatar, gender: rawGender)
        : null;
    final String? normalizedAsset = (rawAsset != null && rawAsset.isNotEmpty)
        ? (rawAsset.startsWith('assets/')
            ? rawAsset
            : host.resolveAvatar(rawAsset, gender: rawGender))
        : null;

    String? resolvedAvatarUrl = (normalizedAvatar != null &&
            normalizedAvatar.isNotEmpty &&
            normalizedAvatar.startsWith('http'))
        ? normalizedAvatar
        : (normalizedAsset != null && normalizedAsset.startsWith('http')
            ? normalizedAsset
            : null);

    String? resolvedAssetPath = (normalizedAsset != null &&
            normalizedAsset.isNotEmpty &&
            !normalizedAsset.startsWith('http'))
        ? normalizedAsset
        : (normalizedAvatar != null &&
                normalizedAvatar.isNotEmpty &&
                !normalizedAvatar.startsWith('http'))
            ? normalizedAvatar
            : null;

    if (resolvedAvatarUrl == null && resolvedAssetPath == null) {
      if (isAnonymousQuote) {
        resolvedAssetPath = host.anonymousAvatar;
      } else if (isSupervisor) {
        resolvedAssetPath = host.adminAvatar;
      } else if (isRepliedMe) {
        if (isExpert) {
          final expAvatar = host.getActiveLoggedInExpertAvatar();
          if (expAvatar != null && expAvatar.startsWith('http')) {
            resolvedAvatarUrl = expAvatar;
          } else {
            resolvedAssetPath = host.resolveExpertAvatar(
              expAvatar,
              name: repliedTo['senderName']?.toString(),
            );
          }
        } else {
          final avatar = host.getCurrentClientAvatar();
          if (avatar != null && avatar.startsWith('http')) {
            resolvedAvatarUrl = avatar;
          } else if (avatar != null && avatar.isNotEmpty) {
            resolvedAssetPath = avatar;
          } else {
            resolvedAssetPath = host.getDefaultAvatarByGender(
              host.getCurrentUserGender(),
            );
          }
        }
      } else if (isExpert) {
        resolvedAssetPath = host.resolveExpertAvatar(null, name: senderName);
      } else {
        resolvedAssetPath = host.getDefaultAvatarByGender(rawGender);
      }
    }

    final String? effectiveGender = isAnonymousQuote
        ? null
        : ((isRepliedMe && !isExpert && !isSupervisor)
            ? (host.getCurrentUserGender() ?? rawGender)
            : rawGender);

    final Widget avatarWidget = ChatUserAvatar(
      imageUrl: resolvedAvatarUrl,
      assetPath: resolvedAssetPath,
      gender: effectiveGender,
      size: 38.0,
      borderWidth: 1.0,
      isExpert: isExpert,
      isPaid: isRepliedPaid,
      isVerified: isRepliedVerified,
    );

    // 4. فحص نوع المحتوى (محذوف، صوتي، صورة، أو نص عادي)
    final bool isDeletedQuote = repliedTo['is_deleted'] == true ||
        repliedTo['isDeleted'] == true ||
        (replyMeta != null &&
            (replyMeta['is_deleted'] == true ||
                replyMeta['isDeleted'] == true));
    final String rawText =
        (repliedTo['text'] ?? repliedTo['content'] ?? '').toString();
    final String rawAudioUrl = (repliedTo['audioUrl'] ?? '').toString().trim();
    final bool isVoice = !isDeletedQuote &&
        (repliedTo['isVoice'] == true ||
            repliedTo['type'] == 'voice' ||
            repliedTo['type'] == 'audio' ||
            rawAudioUrl.isNotEmpty ||
            rawText.contains('.m4a') ||
            rawText.contains('/chat_audio/') ||
            rawText.contains('.wav') ||
            rawText.contains('.mp3'));

    final String rawImgVal = (repliedTo['image'] ?? '').toString().trim();
    final bool isImage = !isDeletedQuote &&
        (repliedTo['type'] == 'image' ||
            repliedTo['message_type'] == 'image' ||
            rawImgVal.isNotEmpty);

    int? durationSeconds;
    if (isVoice) {
      final rawDur =
          repliedTo['duration'] ?? (replyMeta != null ? replyMeta['duration'] : null);
      if (rawDur is int) {
        durationSeconds = rawDur;
      } else if (rawDur != null) {
        durationSeconds = int.tryParse(rawDur.toString());
      }
    }

    final Color mediaLabelColor =
        isDark ? WPChatColors.darkTextPrimary : Colors.black;
    Widget contentWidget;
    if (isDeletedQuote) {
      contentWidget = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.block_flipped,
            size: 13.5,
            color: isDark ? Colors.white54 : const Color(0xFF78909C),
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              'تم حذف هذه الرسالة',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isDark ? Colors.white60 : const Color(0xFF64748B),
                fontSize: 12.0,
                fontStyle: FontStyle.italic,
                height: 1.25,
              ),
            ),
          ),
        ],
      );
    } else if (isVoice) {
      String durationStr = '';
      if (durationSeconds != null && durationSeconds > 0) {
        final mins = (durationSeconds ~/ 60).toString().padLeft(2, '0');
        final secs = (durationSeconds % 60).toString().padLeft(2, '0');
        durationStr = ' ($mins:$secs)';
      }
      contentWidget = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.mic_rounded, size: 14.5, color: mediaLabelColor),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              'تسجيل صوتي$durationStr',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w600,
                color: mediaLabelColor,
              ),
            ),
          ),
        ],
      );
    } else if (isImage) {
      contentWidget = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.image_rounded, size: 14.5, color: mediaLabelColor),
          const SizedBox(width: 4),
          Text(
            'صورة',
            style: TextStyle(
              fontSize: 12.0,
              fontWeight: FontWeight.w600,
              color: mediaLabelColor,
            ),
          ),
        ],
      );
    } else {
      contentWidget = Text(
        rawText.isNotEmpty ? rawText : '...',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: isDark
              ? (isRepliedMe
                  ? WPChatColors.darkTextPrimary
                  : WPChatColors.darkTextSecondary)
              : (isRepliedMe ? Colors.black : const Color(0xFF334155)),
          fontSize: isPreview ? 12.5 : 15.5,
          height: isPreview ? 1.25 : 1.5,
        ),
      );
    }

    if (!isPreview) {
      final Color labelColor =
          isDark ? WPChatColors.darkTextSecondary : const Color(0xFF64748B);
      final String shortReplier =
          (replierName != null && replierName!.trim().isNotEmpty)
              ? host.formatParticipantShortName(replierName!.trim())
              : 'الطرف الآخر';
      final String replyActionLabel = isMe
          ? (isRepliedMe
              ? 'لقد قمت بالرد على نفسك'
              : 'لقد قمت بالرد على $senderName')
          : (isRepliedMe
              ? 'قام $shortReplier بالرد عليك'
              : 'قام $shortReplier بالرد على $senderName');

      return Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.reply_rounded, size: 14, color: labelColor),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    replyActionLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w600,
                      color: labelColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          GestureDetector(
            onTap: onTap,
            behavior: HitTestBehavior.opaque,
            child: Container(
              constraints: const BoxConstraints(minWidth: 60),
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 12,
                bottom: 16,
              ),
              decoration: BoxDecoration(
                color: isRepliedMe
                    ? (isDark
                        ? WPChatColors.sentBubbleDarkSolid
                        : WPChatColors.sentBubbleLight)
                    : (isDark
                        ? WPChatColors.receivedBubbleDark
                        : Colors.white),
                gradient: (isDark && isRepliedMe)
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          WPChatColors.sentBubbleDarkTop,
                          WPChatColors.sentBubbleDarkBottom,
                        ],
                      )
                    : null,
                borderRadius: BorderRadius.circular(18),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 2,
                          offset: const Offset(0, 0.5),
                        ),
                      ],
              ),
              child: contentWidget,
            ),
          ),
        ],
      );
    }

    // الحاوية البيضاء النقية المزودة بذيل فقاعة يشير إلى الأفاتار (لمعاينة الرد أسفل الشاشة)
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final Widget quoteCard = CustomPaint(
      painter: ReplyBubbleWithTailPainter(
        color: isDark ? WPChatColors.darkElevatedSurface : Colors.white,
        borderColor: isDark
            ? WPChatColors.darkBorder
            : Colors.black.withValues(alpha: 0.05),
        hasShadow: false,
        isRtl: isRtl,
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.only(
          start: 16,
          end: 10,
          top: 7,
          bottom: 7,
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 3.5,
                decoration: BoxDecoration(
                  color: indicatorColor,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            senderName,
                            style: TextStyle(
                              color: isDark
                                  ? WPChatColors.darkTextPrimary
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.0,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (onClose != null) ...[
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: onClose,
                            behavior: HitTestBehavior.opaque,
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.1)
                                    : Colors.grey.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close_rounded,
                                size: 15,
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF6B7280),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    contentWidget,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return Container(
      margin: EdgeInsets.zero,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          avatarWidget,
          const SizedBox(width: 6),
          Flexible(child: quoteCard),
        ],
      ),
    );
  }
}
