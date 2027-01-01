import 'package:flutter/material.dart';
import 'chat_host_config.dart';
import 'chat_reply_quote.dart';
import 'chat_theme.dart';
import 'chat_user_avatar.dart';

/// فقاعة الرسالة الموحدة بين تطبيق طمأنينة ولوحة التحكم
class ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  final String? senderName;
  final Color? senderNameColor;
  final String? senderAvatarUrl;
  final String? senderAssetPath;
  final String? senderGender;
  final String time;
  final bool isTyping;
  final bool isVoiceChatStatus;
  final String? reaction;
  final Map<String, String>? reactions;
  final Map<String, String>? reactionAvatars;
  final Function(LongPressStartDetails)? onLongPressStart;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final VoidCallback? onReport;
  final VoidCallback? onReply;
  final VoidCallback? onReplyTap;
  final VoidCallback? onCopy;
  final Map<String, dynamic>? repliedTo;
  final bool isPaid;
  final bool isRated;
  final bool isExpert;
  final bool isVerified;
  final bool isSupervisor;
  final bool isPlatform;
  final String? supervisorTitle;
  final VoidCallback? onPay;
  final VoidCallback? onRate;
  final bool isLastMyMessage;
  final bool isLastExpertMessage;
  final bool isFirstInGroup;
  final bool isLastInGroup;
  final String? autoBadge;
  final bool isClientMessage;
  final Widget? voiceWidget;
  final bool isVoice;
  final bool isReadOnly;
  final bool isEdited;
  final bool isDeleted;
  final bool isSupervisorAuditView;
  final bool? maskDeletedContent;
  final DateTime? createdAt;
  final VoidCallback? onAvatarTap;
  final String sendStatus;
  final VoidCallback? onRetrySend;

  const ChatBubble({
    super.key,
    required this.text,
    required this.isMe,
    this.senderName,
    this.senderNameColor,
    this.senderAvatarUrl,
    this.senderAssetPath,
    this.senderGender,
    required this.time,
    this.isTyping = false,
    this.isVoiceChatStatus = false,
    this.reaction,
    this.reactions,
    this.reactionAvatars,
    this.onLongPressStart,
    this.onDelete,
    this.onEdit,
    this.onReport,
    this.onReply,
    this.onReplyTap,
    this.onCopy,
    this.repliedTo,
    this.isPaid = false,
    this.isRated = false,
    this.isExpert = false,
    this.isVerified = false,
    this.isSupervisor = false,
    this.isPlatform = false,
    this.supervisorTitle,
    this.onPay,
    this.onRate,
    this.isLastMyMessage = false,
    this.isLastExpertMessage = true,
    this.isFirstInGroup = true,
    this.isLastInGroup = true,
    this.autoBadge,
    this.isClientMessage = false,
    this.voiceWidget,
    this.isVoice = false,
    this.isReadOnly = false,
    this.isEdited = false,
    this.isDeleted = false,
    this.isSupervisorAuditView = false,
    this.maskDeletedContent,
    this.createdAt,
    this.onAvatarTap,
    this.sendStatus = 'sent',
    this.onRetrySend,
  });

  bool get isPlatformSender =>
      !isSupervisor &&
      (isPlatform ||
          senderName == 'منظومة طمأنينة' ||
          senderName == 'منظومة طمأنينة 🌸');

  bool get _effectiveSupervisorAudit =>
      maskDeletedContent != null ? !maskDeletedContent! : isSupervisorAuditView;

  static Color _resolveSenderNameColor(Color? raw, bool isDark) {
    if (!isDark) return raw ?? WPChatColors.brandDeepTeal;
    if (raw == null ||
        raw == WPChatColors.brandDeepTeal ||
        raw == const Color(0xFF2C5E6E) ||
        raw == const Color(0xFF2C6B80)) {
      return WPChatColors.darkChampagneBright;
    }
    if (raw == const Color(0xFF8C711F) || raw == const Color(0xFF8F7341)) {
      return const Color(0xFFFFD54F);
    }
    if (raw.computeLuminance() < 0.22) {
      return Color.lerp(raw, Colors.white, 0.55)!;
    }
    return raw;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final host = WPChatHostConfig.instance;
    final Color timeTextColor =
        isDark ? WPChatColors.darkTextSecondary : Colors.grey[600]!;
    final bool isSenderExpert =
        !isMe && !isPlatformSender && !isSupervisor && !isClientMessage && isExpert;
    final bool showAuditView = _effectiveSupervisorAudit;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: isMe ? 40 : 0,
        end: isMe ? 0 : 40,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isMe &&
              (senderAvatarUrl != null ||
                  senderAssetPath != null ||
                  isSupervisor ||
                  isPlatformSender)) ...[
            if (isFirstInGroup)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: onAvatarTap,
                    child: ChatUserAvatar(
                      imageUrl: (isPlatformSender || isSupervisor)
                          ? null
                          : senderAvatarUrl,
                      assetPath: isPlatformSender
                          ? host.platformAvatar
                          : (isSupervisor
                              ? host.adminAvatar
                              : (senderAssetPath != null &&
                                      senderAssetPath!.trim().isNotEmpty
                                  ? senderAssetPath
                                  : null)),
                      gender: senderGender,
                      size: 48,
                      borderWidth: 1.0,
                      isPaid: isPaid,
                      isExpert: isSenderExpert,
                      isVerified: false,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _formatClockTime(time),
                    style: TextStyle(
                      fontSize: 10.5,
                      color: timeTextColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            else
              const SizedBox(width: 48),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (isMe && sendStatus == 'failed') ...[
                  GestureDetector(
                    onTap: onRetrySend,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      width: 28,
                      height: 28,
                      margin: const EdgeInsetsDirectional.only(end: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE53935).withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFE53935).withValues(alpha: 0.45),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.refresh_rounded,
                        size: 16,
                        color: Color(0xFFE53935),
                      ),
                    ),
                  ),
                ],
                Flexible(
                  child: Builder(
                    builder: (context) {
                      final bool showTombstoneOnly = isDeleted && !showAuditView;
                      final bool hasExternalReplyQuote =
                          !showTombstoneOnly && repliedTo != null;
                      final double maxBubbleWidth =
                          MediaQuery.sizeOf(context).width *
                              ((!showTombstoneOnly &&
                                      (voiceWidget != null || isVoice))
                                  ? 0.78
                                  : 0.72);

                      final Widget bubbleCard = GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onLongPressStart: onLongPressStart,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            CustomPaint(
                              painter: WhatsAppBubblePainter(
                                isMe: isMe,
                                isRtl: Directionality.of(context) == TextDirection.rtl,
                                isFirstInGroup: isFirstInGroup,
                                isLastInGroup: isLastInGroup,
                                color: isDark
                                    ? (isMe
                                        ? WPChatColors.sentBubbleDarkSolid
                                        : WPChatColors.receivedBubbleDark)
                                    : (isMe
                                        ? WPChatColors.sentBubbleLight
                                        : Colors.white),
                                gradient: (isDark && isMe)
                                    ? const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          WPChatColors.sentBubbleDarkTop,
                                          WPChatColors.sentBubbleDarkBottom,
                                        ],
                                      )
                                    : null,
                                borderColor: null,
                                showShadow: !isDark,
                                isPaid: isPaid,
                                hasClientGradient: false,
                              ),
                              child: IntrinsicWidth(
                                child: Builder(
                                  builder: (context) {
                                    final bool effectiveVoiceLayout =
                                        !showTombstoneOnly &&
                                        (voiceWidget != null || isVoice);
                                    final double minBubbleWidth =
                                        effectiveVoiceLayout
                                            ? (maxBubbleWidth < 265
                                                ? maxBubbleWidth
                                                : 265)
                                            : (maxBubbleWidth < 60
                                                ? maxBubbleWidth
                                                : 60);
                                    return Container(
                                      padding: effectiveVoiceLayout
                                          ? const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            )
                                          : const EdgeInsets.symmetric(
                                              horizontal: 20,
                                              vertical: 12,
                                            ),
                                      constraints: BoxConstraints(
                                        maxWidth: maxBubbleWidth,
                                        minWidth: minBubbleWidth,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (isFirstInGroup &&
                                              !showTombstoneOnly &&
                                              senderName != null &&
                                              senderName!.trim().isNotEmpty) ...[
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Flexible(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                      bottom: 2.0,
                                                    ),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Flexible(
                                                          child: Text(
                                                            senderName!,
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyle(
                                                              color:
                                                                  _resolveSenderNameColor(
                                                                senderNameColor,
                                                                isDark,
                                                              ),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: 15.5,
                                                            ),
                                                          ),
                                                        ),
                                                        if (isVerified ||
                                                            isSupervisor) ...[
                                                          const SizedBox(
                                                            width: 4,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .verified_rounded,
                                                            color: isDark
                                                                ? const Color(
                                                                    0xFFFFD54F,
                                                                  )
                                                                : const Color(
                                                                    0xFFD4AF37,
                                                                  ),
                                                            size: 15,
                                                          ),
                                                        ],
                                                        if (!isPlatformSender &&
                                                            autoBadge == null &&
                                                            isExpert &&
                                                            !isPaid &&
                                                            !isMe &&
                                                            isLastExpertMessage &&
                                                            onPay != null) ...[
                                                          const SizedBox(
                                                            width: 8,
                                                          ),
                                                          _buildPayExpertButton(),
                                                        ],
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                          ],
                                          if (isDeleted && showAuditView)
                                            _buildSupervisorDeletedAuditBadge(
                                              isDark,
                                            ),
                                          if (showTombstoneOnly)
                                            _buildDeletedTombstoneContent(
                                              isDark,
                                            )
                                          else if (voiceWidget != null)
                                            voiceWidget!
                                          else if (isVoiceChatStatus)
                                            _buildVoiceChatStatusBox(isDark)
                                          else ...[
                                            isTyping
                                                ? _buildTypingIndicator()
                                                : isMe
                                                    ? _buildMessageContent(
                                                        context,
                                                      )
                                                    : _buildMessageContent(
                                                        context,
                                                      ),
                                          ],
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            if (((reactions?.values.any((e) => e.trim().isNotEmpty) ??
                                        false) ||
                                    (reaction?.trim().isNotEmpty ?? false)) &&
                                !showTombstoneOnly)
                              PositionedDirectional(
                                end: isMe ? 8 : null,
                                start: isMe ? null : 8,
                                bottom: -18,
                                child: Builder(
                                  builder: (context) {
                                    final double reactionFontSize =
                                        (MediaQuery.sizeOf(context).width *
                                                0.048)
                                            .clamp(17.0, 20.0);
                                    final double countFontSize =
                                        (reactionFontSize - 5.5)
                                            .clamp(12.0, 14.0);
                                    final Map<String, List<String>> emojiUsers =
                                        {};
                                    if (reactions != null &&
                                        reactions!.isNotEmpty) {
                                      for (final entry in reactions!.entries) {
                                        final clean = entry.value.trim();
                                        if (clean.isNotEmpty) {
                                          (emojiUsers[clean] ??= [])
                                              .add(entry.key);
                                        }
                                      }
                                    }
                                    if (emojiUsers.isEmpty &&
                                        reaction != null &&
                                        reaction!.trim().isNotEmpty) {
                                      emojiUsers[reaction!.trim()] = const [];
                                    }
                                    final Color pillBg = isDark
                                        ? WPChatColors.darkElevatedSurface
                                        : Colors.white;
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: pillBg,
                                        borderRadius: BorderRadius.circular(16),
                                        border: isDark
                                            ? Border.all(
                                                color: WPChatColors.darkBorder,
                                                width: 0.8,
                                              )
                                            : null,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: isDark ? 0.25 : 0.1,
                                            ),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children:
                                            emojiUsers.entries.map((entry) {
                                          final userIds = entry.value;
                                          final bool showAvatars =
                                              reactionAvatars != null &&
                                                  userIds.isNotEmpty;
                                          final visibleUsers = showAvatars
                                              ? userIds.take(3).toList()
                                              : const <String>[];
                                           final int extraCount = showAvatars
                                              ? (userIds.length -
                                                  visibleUsers.length)
                                              : 0;
                                          final double avatarSize =
                                              (reactionFontSize + 2.0)
                                                  .clamp(19.0, 22.0);
                                          final double avatarStep =
                                              avatarSize * 0.65;
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 2,
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  entry.key,
                                                  style: TextStyle(
                                                    fontSize: reactionFontSize,
                                                    height: 1.15,
                                                  ),
                                                ),
                                                if (showAvatars) ...[
                                                  const SizedBox(width: 4),
                                                  SizedBox(
                                                    height: avatarSize,
                                                    width: avatarSize +
                                                        (visibleUsers.length -
                                                                1) *
                                                            avatarStep,
                                                    child: Stack(
                                                      clipBehavior: Clip.none,
                                                      children: [
                                                        for (int idx = 0;
                                                            idx <
                                                                visibleUsers
                                                                    .length;
                                                            idx++)
                                                          Positioned(
                                                            left: idx *
                                                                avatarStep,
                                                            top: 0,
                                                            child: Container(
                                                              width: avatarSize,
                                                              height:
                                                                  avatarSize,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border
                                                                    .all(
                                                                  color: pillBg,
                                                                  width: 1.2,
                                                                ),
                                                              ),
                                                              child: ClipOval(
                                                                child:
                                                                    Builder(
                                                                  builder: (_) {
                                                                    final uid =
                                                                        visibleUsers[
                                                                            idx];
                                                                    final rawAv =
                                                                        (reactionAvatars![uid] ??
                                                                                (uid == '0'
                                                                                    ? host.adminAvatar
                                                                                    : ''))
                                                                            .trim();
                                                                    final bool
                                                                        hasAv =
                                                                        rawAv
                                                                            .isNotEmpty;
                                                                    final bool
                                                                        isAsset =
                                                                        hasAv &&
                                                                            !rawAv.startsWith('http');
                                                                    return ChatUserAvatar(
                                                                      size:
                                                                          avatarSize -
                                                                              2.4,
                                                                      borderWidth:
                                                                          0,
                                                                      imageUrl:
                                                                          (hasAv && !isAsset)
                                                                              ? rawAv
                                                                              : null,
                                                                      assetPath:
                                                                          (hasAv && isAsset)
                                                                              ? rawAv
                                                                              : null,
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                  if (extraCount > 0) ...[
                                                    const SizedBox(width: 2),
                                                    Text(
                                                      '+$extraCount',
                                                      style: TextStyle(
                                                        fontSize: countFontSize,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: isDark
                                                            ? WPChatColors
                                                                .darkTextPrimary
                                                            : Colors.black87,
                                                      ),
                                                    ),
                                                  ],
                                                ] else if (userIds.length >
                                                    1) ...[
                                                  const SizedBox(width: 2),
                                                  Text(
                                                    '${userIds.length}',
                                                    style: TextStyle(
                                                      fontSize: countFontSize,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: isDark
                                                          ? WPChatColors
                                                              .darkTextPrimary
                                                          : Colors.black87,
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                          ],
                        ),
                      );

                      final Map<String, int> emojiCounts = {};
                      if (reactions != null && reactions!.isNotEmpty) {
                        for (final emoji in reactions!.values) {
                          final clean = emoji.trim();
                          if (clean.isNotEmpty) {
                            emojiCounts[clean] =
                                (emojiCounts[clean] ?? 0) + 1;
                          }
                        }
                      }
                      if (emojiCounts.isEmpty &&
                          reaction != null &&
                          reaction!.trim().isNotEmpty) {
                        emojiCounts[reaction!.trim()] = 1;
                      }
                      final bool hasVisibleReaction =
                          emojiCounts.isNotEmpty && !showTombstoneOnly;
                      final Widget paddedBubbleWithReaction = hasVisibleReaction
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: bubbleCard,
                            )
                          : bubbleCard;

                      if (!hasExternalReplyQuote) {
                        return paddedBubbleWithReaction;
                      }

                      return Column(
                        crossAxisAlignment: isMe
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: maxBubbleWidth,
                            ),
                            child: _buildReplyQuote(context),
                          ),
                          Transform.translate(
                            offset: const Offset(0, -6),
                            child: paddedBubbleWithReaction,
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          if (isMe) ...[
            const SizedBox(width: 6),
            if (isFirstInGroup)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (senderAvatarUrl != null || senderAssetPath != null) ...[
                    GestureDetector(
                      onTap: onAvatarTap,
                      child: ChatUserAvatar(
                        imageUrl: senderAvatarUrl,
                        assetPath: senderAssetPath,
                        gender: senderGender,
                        size: 48,
                        borderWidth: 1.0,
                        isPaid: isPaid,
                        isExpert: isSenderExpert,
                        isVerified: false,
                      ),
                    ),
                    const SizedBox(height: 3),
                  ],
                  if (sendStatus == 'failed')
                    GestureDetector(
                      onTap: onRetrySend,
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            size: 13,
                            color: Color(0xFFE53935),
                          ),
                          SizedBox(width: 2),
                          Text(
                            'فشل',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFFE53935),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (sendStatus == 'sending')
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatCompactTime(time),
                          style: TextStyle(
                            fontSize: 12.5,
                            color: timeTextColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          Icons.schedule_rounded,
                          size: 14,
                          color: timeTextColor.withValues(alpha: 0.7),
                        ),
                      ],
                    )
                  else if (isLastMyMessage)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatCompactTime(time),
                          style: TextStyle(
                            fontSize: 12.5,
                            color: timeTextColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          Icons.done_all,
                          size: 14,
                          color: isDark
                              ? WPChatColors.darkChampagneBright
                              : Colors.blue[400],
                        ),
                      ],
                    )
                  else
                    Text(
                      _formatClockTime(time),
                      style: TextStyle(
                        fontSize: 12.5,
                        color: timeTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              )
            else
              const SizedBox(width: 48),
          ],
        ],
      ),
    );
  }

  Widget _buildPayExpertButton() {
    return GestureDetector(
      onTap: onPay,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3.5),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2E7D32), Color(0xFF388E3C)],
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2E7D32).withValues(alpha: 0.25),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.payments_rounded, color: Colors.white, size: 13),
            SizedBox(width: 4),
            Text(
              'صرف المستحقات',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyQuote(BuildContext context) {
    return ChatReplyQuote(
      repliedTo: repliedTo!,
      isMe: isMe,
      replierName: senderName,
      onTap: onReplyTap,
    );
  }

  Widget _buildDeletedTombstoneContent(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.block_flipped,
            size: 15,
            color: isDark ? Colors.white54 : const Color(0xFF78909C),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              isMe ? 'قمتَ بحذف هذه الرسالة' : 'تم حذف هذه الرسالة',
              style: TextStyle(
                color: isDark ? Colors.white60 : const Color(0xFF64748B),
                fontSize: 16,
                fontStyle: FontStyle.italic,
                height: 1.3,
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupervisorDeletedAuditBadge(bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF3A1D22) : const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark
              ? const Color(0xFFEF5350).withValues(alpha: 0.45)
              : const Color(0xFFEF9A9A),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.delete_outline_rounded,
            size: 13.5,
            color: isDark ? const Color(0xFFFCA5A5) : const Color(0xFFC62828),
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              isMe ? 'محذوفة (تظهر للإدارة فقط)' : 'محذوفة من قِبل المرسل',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color:
                    isDark ? const Color(0xFFFCA5A5) : const Color(0xFFC62828),
                fontSize: 13,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageContent(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color mainColor =
        isDark ? WPChatColors.darkTextPrimary : Colors.black;
    final Color editedColor =
        isDark ? Colors.white60 : const Color(0xFF6B7280);
    if (!isEdited) {
      return Text(
        text,
        style: TextStyle(
          color: mainColor,
          fontSize: 17.5,
          height: 1.5,
          fontWeight: FontWeight.normal,
        ),
        textAlign: TextAlign.start,
      );
    }
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: text,
            style: TextStyle(
              color: mainColor,
              fontSize: 17.5,
              height: 1.5,
              fontWeight: FontWeight.normal,
            ),
          ),
          TextSpan(
            text: '  (معدلة)',
            style: TextStyle(
              fontSize: 13,
              color: editedColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.start,
    );
  }

  static String _formatClockTime(String rawTime) {
    final t = rawTime.trim();
    if (t.isEmpty) return '';

    String normalized = t.contains('T') ? t : t.replaceAll(' ', 'T');
    final bool hasTimezone = normalized.endsWith('Z') ||
        normalized.endsWith('z') ||
        RegExp(r'[+-]\d{2}:?\d{2}$').hasMatch(normalized);
    if (!hasTimezone && normalized.contains('T')) {
      normalized = '${normalized}Z';
    }
    final parsed = DateTime.tryParse(normalized);
    if (parsed != null && (t.contains('-') || t.contains('/'))) {
      final dt = parsed.toLocal();
      final hour12 = dt.hour % 12 == 0 ? 12 : (dt.hour % 12);
      final hStr = hour12.toString().padLeft(2, '0');
      final mStr = dt.minute.toString().padLeft(2, '0');
      final period = dt.hour >= 12 ? 'م' : 'ص';
      return '$hStr:$mStr $period';
    }

    final parts = t.split(':');
    if (parts.length >= 2) {
      final h = int.tryParse(parts[0].trim());
      final m = int.tryParse(parts[1].trim().replaceAll(RegExp(r'[^\d]'), ''));
      if (h != null && m != null) {
        final hour12 = h % 12 == 0 ? 12 : (h % 12);
        final hStr = hour12.toString().padLeft(2, '0');
        final mStr = m.toString().padLeft(2, '0');
        String period = '';
        if (t.contains('ص')) {
          period = 'ص';
        } else if (t.contains('م')) {
          period = 'م';
        } else {
          period = h >= 12 ? 'م' : 'ص';
        }
        return '$hStr:$mStr $period';
      }
    }

    return t;
  }

  static String _formatCompactTime(String rawTime) {
    final t = rawTime.trim();
    if (t.isEmpty) return '';
    if (RegExp(r'^\d+\s*(ث|د|س|ي|أ|ش|ع)$').hasMatch(t)) {
      return t;
    }
    if (t == 'الآن') return t;

    final parts = t.split(':');
    if (parts.length == 2) {
      final hour = int.tryParse(parts[0].trim());
      final min = int.tryParse(parts[1].trim());
      if (hour != null && min != null) {
        final now = DateTime.now();
        var msgDate = DateTime(now.year, now.month, now.day, hour, min);
        if (msgDate.isAfter(now.add(const Duration(minutes: 1)))) {
          msgDate = msgDate.subtract(const Duration(days: 1));
        }
        final diff = now.difference(msgDate);
        if (diff.isNegative) return 'الآن';
        if (diff.inSeconds < 60) {
          return diff.inSeconds <= 5 ? 'الآن' : '${diff.inSeconds} ث';
        }
        if (diff.inMinutes < 60) return '${diff.inMinutes} د';
        if (diff.inHours < 24) return '${diff.inHours} س';
        if (diff.inDays < 7) return '${diff.inDays} ي';
        if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} أ';
        if (diff.inDays < 365) return '${(diff.inDays / 30).floor()} ش';
        return '${(diff.inDays / 365).floor()} ع';
      }
    }

    String normalized = t.contains('T') ? t : t.replaceAll(' ', 'T');
    final bool hasTimezone = normalized.endsWith('Z') ||
        normalized.endsWith('z') ||
        RegExp(r'[+-]\d{2}:?\d{2}$').hasMatch(normalized);
    if (!hasTimezone && normalized.contains('T')) {
      normalized = '${normalized}Z';
    }
    final parsed = DateTime.tryParse(normalized)?.toLocal();
    if (parsed != null) {
      final now = DateTime.now();
      final diff = now.difference(parsed);
      if (diff.isNegative) return 'الآن';
      if (diff.inSeconds < 60) {
        return diff.inSeconds <= 5 ? 'الآن' : '${diff.inSeconds} ث';
      }
      if (diff.inMinutes < 60) return '${diff.inMinutes} د';
      if (diff.inHours < 24) return '${diff.inHours} س';
      if (diff.inDays < 7) return '${diff.inDays} ي';
      if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} أ';
      if (diff.inDays < 365) return '${(diff.inDays / 30).floor()} ش';
      return '${(diff.inDays / 365).floor()} ع';
    }
    return t;
  }

  static void showDetailsModal(
    BuildContext context, {
    required String text,
    required bool isMe,
    String? senderName,
    required String time,
    bool isVoice = false,
    bool isDeleted = false,
    bool isSupervisorAuditView = false,
    bool? maskDeletedContent,
    String? staffSenderName,
  }) {
    final bool auditView = maskDeletedContent != null
        ? !maskDeletedContent
        : isSupervisorAuditView;
    final bool maskedDeleted = isDeleted && !auditView;
    final String displayContent = maskedDeleted
        ? 'رسالة محذوفة 🚫'
        : (isVoice ? 'رسالة صوتية 🎤' : (text.trim().isEmpty ? '—' : text));
    final String statusText = isDeleted
        ? (auditView
            ? 'محذوفة من قِبل المرسل (مرئية للإدارة)'
            : (isMe ? 'قمتَ بحذفها' : 'تم حذفها من قِبل المرسل'))
        : (isMe ? 'تم التسليم والقراءة ✓✓' : 'مستلمة');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        final bool isDark = Theme.of(sheetCtx).brightness == Brightness.dark;
        return Directionality(
          textDirection: TextDirection.rtl,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetCtx).height * 0.78,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? WPChatColors.darkCardSurface : Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                border: isDark
                    ? const Border(
                        top: BorderSide(color: WPChatColors.darkBorder),
                      )
                    : null,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white24 : Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: isDark
                            ? WPChatColors.darkGoldenPrimary
                            : WPChatColors.brandTeal,
                        size: 22,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'تفاصيل الرسالة',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? WPChatColors.darkTextPrimary
                              : const Color(0xFF1D1D1D),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    height: 24,
                    color: isDark ? WPChatColors.darkBorder : null,
                  ),
                  _buildDetailRow(
                    icon: Icons.person_outline_rounded,
                    label: 'المرسل',
                    value: (senderName != null && senderName.trim().isNotEmpty)
                        ? senderName
                        : (isMe ? 'أنت' : 'الطرف الآخر'),
                    isDark: isDark,
                  ),
                  if (staffSenderName != null &&
                      staffSenderName.trim().isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _buildDetailRow(
                      icon: Icons.badge_outlined,
                      label: 'مرسل الرد الفعلي',
                      value: staffSenderName.trim(),
                      isDark: isDark,
                    ),
                  ],
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    icon: Icons.access_time_rounded,
                    label: 'وقت الإرسال',
                    value: _getFullDateTimeString(time),
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    icon: isDeleted
                        ? Icons.delete_outline_rounded
                        : Icons.done_all_rounded,
                    label: 'حالة الرسالة',
                    value: statusText,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    icon: isVoice
                        ? Icons.mic_none_rounded
                        : Icons.chat_bubble_outline_rounded,
                    label: isVoice ? 'نوع الرسالة' : 'نص الرسالة',
                    value: displayContent,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ),
        ),
        ),
        );
      },
    );
  }

  static Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    bool isDark = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: isDark
              ? WPChatColors.darkTextSecondary
              : const Color(0xFF54656F),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 85,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isDark
                  ? WPChatColors.darkTextSecondary
                  : const Color(0xFF757575),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 13.5,
              color: isDark
                  ? WPChatColors.darkTextPrimary
                  : const Color(0xFF1D1D1D),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  static String _getFullDateTimeString(String rawTime) {
    final parts = rawTime.trim().split(':');
    if (parts.length == 2) {
      final hour = int.tryParse(parts[0].trim());
      final min = int.tryParse(parts[1].trim());
      if (hour != null && min != null) {
        final period = hour >= 12 ? 'م' : 'ص';
        final displayHour = hour > 12 ? (hour - 12) : (hour == 0 ? 12 : hour);
        final minStr = min < 10 ? '0$min' : '$min';
        return 'اليوم، $displayHour:$minStr $period';
      }
    }
    String normalized = rawTime.contains('T') ? rawTime : rawTime.replaceAll(' ', 'T');
    final bool hasTimezone = normalized.endsWith('Z') ||
        normalized.endsWith('z') ||
        RegExp(r'[+-]\d{2}:?\d{2}$').hasMatch(normalized);
    if (!hasTimezone && normalized.contains('T')) {
      normalized = '${normalized}Z';
    }
    final parsed = DateTime.tryParse(normalized)?.toLocal();
    if (parsed != null) {
      final hour = parsed.hour;
      final min = parsed.minute;
      final period = hour >= 12 ? 'م' : 'ص';
      final displayHour = hour > 12 ? (hour - 12) : (hour == 0 ? 12 : hour);
      final minStr = min < 10 ? '0$min' : '$min';
      return '${parsed.year}/${parsed.month}/${parsed.day}، $displayHour:$minStr $period';
    }
    return rawTime.isNotEmpty ? rawTime : 'الآن';
  }

  Widget _buildVoiceChatStatusBox(bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF162B3A) : const Color(0xFFD6F1FA),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('👋', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'هل تريد التحدث...',
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  'في دردشة صوتية',
                  style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.black54,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: Color(0xFF00BFA5),
              shape: BoxShape.circle,
            ),
          );
        }),
      ),
    );
  }
}

/// رسام خلفية فقاعة الرسالة (متطابق بين التطبيقين)
class WhatsAppBubblePainter extends CustomPainter {
  final bool isMe;
  final bool isRtl;
  final bool isFirstInGroup;
  final bool isLastInGroup;
  final Color color;
  final Gradient? gradient;
  final Color? borderColor;
  final bool showShadow;
  final bool isPaid;
  final bool hasClientGradient;

  WhatsAppBubblePainter({
    required this.isMe,
    this.isRtl = true,
    this.isFirstInGroup = true,
    this.isLastInGroup = true,
    required this.color,
    this.gradient,
    this.borderColor,
    this.showShadow = true,
    this.isPaid = false,
    this.hasClientGradient = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    if (gradient != null) {
      paint.shader = gradient!.createShader(rect);
    }
    final path = Path();
    const double bubbleRadius = 20;
    const double groupedRadius = 6;
    final Radius innerTop = isFirstInGroup
        ? const Radius.circular(bubbleRadius)
        : const Radius.circular(groupedRadius);
    final Radius innerBottom = isLastInGroup
        ? const Radius.circular(bubbleRadius)
        : const Radius.circular(groupedRadius);
    final bool innerOnLeft = isRtl ? isMe : !isMe;

    path.addRRect(
      RRect.fromRectAndCorners(
        rect,
        topLeft: innerOnLeft ? innerTop : const Radius.circular(bubbleRadius),
        topRight: innerOnLeft ? const Radius.circular(bubbleRadius) : innerTop,
        bottomLeft: innerOnLeft ? innerBottom : const Radius.circular(bubbleRadius),
        bottomRight: innerOnLeft ? const Radius.circular(bubbleRadius) : innerBottom,
      ),
    );

    canvas.drawPath(path, paint);

    if (borderColor != null) {
      final borderPaint = Paint()
        ..color = borderColor!
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;
      canvas.drawPath(path, borderPaint);
    }

    if (showShadow) {
      canvas.drawShadow(
        path.shift(const Offset(0, 0.5)),
        Colors.black.withValues(alpha: 0.08),
        1.0,
        false,
      );
    }
  }

  @override
  bool shouldRepaint(covariant WhatsAppBubblePainter oldDelegate) {
    return isMe != oldDelegate.isMe ||
        isRtl != oldDelegate.isRtl ||
        isFirstInGroup != oldDelegate.isFirstInGroup ||
        isLastInGroup != oldDelegate.isLastInGroup ||
        color != oldDelegate.color ||
        gradient != oldDelegate.gradient ||
        borderColor != oldDelegate.borderColor ||
        showShadow != oldDelegate.showShadow ||
        isPaid != oldDelegate.isPaid ||
        hasClientGradient != oldDelegate.hasClientGradient;
  }
}
