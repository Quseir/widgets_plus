import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../chat_date_helpers.dart';
import '../chat_host_config.dart';
import '../chat_theme.dart';

/// كارت الإشعار والقرار الإداري الرسمي الصادر من إدارة طمأنينة (Chat Admin Notice Card)
/// موحّد بين `tamanina` و`tamanina_admin` لضمان تطابق الألوان والتصنيفات (اعتماد تخصص وغيرها).
class ChatAdminNoticeCard extends StatelessWidget {
  final Map<String, dynamic> message;
  final bool isReadOnly;
  final VoidCallback? onActionTap;

  const ChatAdminNoticeCard({
    super.key,
    required this.message,
    this.isReadOnly = false,
    this.onActionTap,
  });

  static const double _avatarDiameter = 74.0;
  static const double _halfAvatar = _avatarDiameter / 2;

  static String _sanitizeForCanvasKit(String text) {
    if (text.isEmpty) return text;
    return text.replaceAll(RegExp(r'[\uFE00-\uFE0F]'), '');
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final meta = message['metadata'] is Map ? message['metadata'] as Map : null;

    final String rawTitle =
        (meta?['action_title'] ?? meta?['title'] ?? message['title'] ?? '')
            .toString()
            .trim();

    final String rawContent =
        (meta?['notes'] ??
                meta?['content'] ??
                message['text'] ??
                message['content'] ??
                '')
            .toString()
            .trim();

    String noticeTitle = rawTitle;
    String noticeBody = rawContent;

    if (noticeTitle.isEmpty && noticeBody.isNotEmpty) {
      if (noticeBody.contains('\n')) {
        final lines = noticeBody.split('\n');
        noticeTitle = lines.first.replaceAll('*', '').trim();
        noticeBody = lines.sublist(1).join('\n').trim();
      } else {
        noticeTitle = 'إشعار إداري رسمي من إدارة طمأنينة';
      }
    } else if (noticeTitle.isEmpty) {
      noticeTitle = 'إشعار إداري رسمي من إدارة طمأنينة';
    }

    if (noticeTitle.contains('تحذير إداري')) {
      noticeTitle = 'تحذير إداري أول';
    }

    String reportedName =
        (meta?['reported_name'] ??
                meta?['specialty_name'] ??
                meta?['target_name'] ??
                message['reported_name'] ??
                message['specialty_name'] ??
                '')
            .toString()
            .trim();

    final String reportedRole = (meta?['reported_role'] ?? '').toString();
    final bool isSpecialty =
        reportedRole == 'expert' ||
        meta?['is_specialty'] == true ||
        meta?['specialty_name'] != null ||
        meta?['report_type'] == 'specialty_report' ||
        meta?['target_screen'] == 'specialty_reports' ||
        noticeTitle.contains('تخصص') ||
        noticeBody.contains('صفحة تخصص') ||
        noticeTitle.contains('الخبير') ||
        noticeBody.contains('الخبير');

    if (reportedName.isEmpty && rawContent.isNotEmpty) {
      final reg1 = RegExp(
        r'بشأن\s+(?:طلبكم\s+لاعتماد\s+(?:صفحة\s+)?تخصص|صفحة\s+تخصص(?:كم)?|صفحة\s+الخبير|صفحة\s+المستخدم|صفحة|حساب)\s*[:：]?\s*\(?([^\n\r\)]+)\)?',
        caseSensitive: false,
      );
      final match1 = reg1.firstMatch(rawContent);
      if (match1 != null && match1.group(1) != null) {
        reportedName = match1.group(1)!.replaceAll('*', '').trim();
      } else {
        final reg2 = RegExp(
          r'بحق\s+(?:صفحة\s+تخصص|صفحة\s+الخبير|صفحة\s+المستخدم|صفحة|حساب)\s*[:：]?\s*([^\n\r]+)',
          caseSensitive: false,
        );
        final match2 = reg2.firstMatch(rawContent);
        if (match2 != null && match2.group(1) != null) {
          reportedName = match2.group(1)!.replaceAll('*', '').trim();
        } else {
          final reg3 = RegExp(
            r'تنشيط\s+صفحة\s+تخصصكم\s*\(?([^\n\r\)]+)\)?',
            caseSensitive: false,
          );
          final match3 = reg3.firstMatch(rawContent);
          if (match3 != null && match3.group(1) != null) {
            reportedName = match3.group(1)!.replaceAll('*', '').trim();
          }
        }
      }
    }

    if (reportedName.contains(' - قسم ')) {
      reportedName = reportedName.split(' - قسم ')[0].trim();
    }

    final String actionType = (meta?['action_type'] ?? '').toString();
    final bool isSpecialtyApproval =
        actionType == 'specialty_approved' ||
        noticeTitle.contains('اعتماد تخصص');
    final bool isSpecialtyRevision =
        actionType == 'specialty_revision' ||
        noticeTitle.contains('تعديل') ||
        rawContent.contains('توجيه إرشادي لاستكمال معايير التخصص');
    final bool isSpecialtyRejection =
        actionType == 'specialty_rejected' ||
        noticeTitle.contains('تعذر قبول طلب تخصص');

    final bool isReassurance =
        meta?['auto_type'] == 'reassurance_action' ||
        meta?['auto_type'] == 'verification_approved' ||
        message['auto_type'] == 'reassurance_action' ||
        message['auto_type'] == 'verification_approved' ||
        isSpecialtyApproval ||
        isSpecialtyRevision ||
        isSpecialtyRejection ||
        noticeTitle.contains('تفريغ') ||
        noticeTitle.contains('إسقاط') ||
        noticeTitle.contains('توثيق') ||
        rawContent.contains('إسقاط وتفريغ') ||
        rawContent.contains('مرحباً بك في أسرة طمأنينة') ||
        rawContent.contains('اعتماد وتنشيط التوثيق');

    final bool isVerification =
        (isReassurance &&
            (meta?['auto_type'] == 'verification_approved' ||
                rawContent.contains('توثيق'))) &&
        !isSpecialtyApproval &&
        !isSpecialtyRevision &&
        !isSpecialtyRejection;

    final String badgeLabel;
    final IconData badgeIcon;

    if (isSpecialtyApproval) {
      badgeLabel = 'صفحة التخصص المعتمدة:';
      badgeIcon = Icons.verified_user_rounded;
    } else if (isSpecialtyRevision) {
      badgeLabel = 'صفحة التخصص المطلوب تعديلها:';
      badgeIcon = Icons.edit_note_rounded;
    } else if (isSpecialtyRejection) {
      badgeLabel = 'صفحة التخصص:';
      badgeIcon = Icons.info_outline_rounded;
    } else if (isVerification) {
      badgeLabel =
          isSpecialty ? 'صفحة التخصص المعتمدة:' : 'الحساب الشخصي المعتمد:';
      badgeIcon = Icons.verified_rounded;
    } else {
      badgeLabel = isSpecialty
          ? 'صفحة التخصص المعنية بالبلاغ:'
          : 'صفحة المستخدم المعنية بالبلاغ:';
      badgeIcon = isSpecialty
          ? Icons.workspace_premium_rounded
          : Icons.account_circle_rounded;
    }

    if (isReassurance) {
      if (noticeTitle.isEmpty ||
          noticeTitle == 'إشعار إداري رسمي من إدارة طمأنينة') {
        noticeTitle =
            (meta?['action_title'] ??
                    (rawContent.contains('توثيق')
                        ? 'اعتماد وتنشيط التوثيق الرسمي'
                        : 'إسقاط وتفريغ الإجراءات السابقة'))
                .toString();
      }
      if (reportedName.isEmpty) {
        reportedName = (meta?['reported_name'] ?? meta?['target_name'] ?? '')
            .toString();
      }
    }

    noticeTitle = _sanitizeForCanvasKit(noticeTitle);
    noticeBody = _sanitizeForCanvasKit(noticeBody);
    reportedName = _sanitizeForCanvasKit(reportedName);

    if (!isReassurance &&
        !isSpecialtyApproval &&
        !isSpecialtyRevision &&
        !isSpecialtyRejection &&
        reportedName.isEmpty) {
      return const SizedBox.shrink();
    }

    final String supervisorName =
        (meta?['supervisor_name'] ?? meta?['supervisor'] ?? '').toString();
    final String specialtyName =
        (meta?['specialty_name'] ?? (isSpecialty ? reportedName : ''))
            .toString();
    final String targetAvatar = _resolveTargetAvatar(meta, message);
    final ({IconData icon, Color color}) statusBadge = _resolveStatusBadge(
      meta: meta,
      noticeTitle: noticeTitle,
      rawContent: rawContent,
      isSpecialtyApproval: isSpecialtyApproval,
      isSpecialtyRevision: isSpecialtyRevision,
      isSpecialtyRejection: isSpecialtyRejection,
      isVerification: isVerification,
      isReassurance: isReassurance,
      isDark: isDark,
    );

    final String timeLabel = ChatDateHelpers.formatMessageTime(
      message['time'] ?? message['created_at'] ?? message['dateTime'],
    );

    return Padding(
      padding: const EdgeInsets.only(
        top: _halfAvatar + 4,
        bottom: 8,
        left: 4,
        right: 4,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: isDark
                    ? WPChatColors.noticeCardGradientDark
                    : WPChatColors.noticeCardGradientLight,
              ),
              border: isDark
                  ? null
                  : Border.all(
                      color: const Color(0xFFB3924B).withValues(alpha: 0.25),
                      width: 1.2,
                    ),
              boxShadow: isDark
                  ? const []
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 18,
                        offset: const Offset(0, 7),
                      ),
                      BoxShadow(
                        color: const Color(0xFFD4AF37).withValues(alpha: 0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                children: [
                  Positioned(
                    top: 14,
                    left: 14,
                    child: _buildWelcomeStyleTimeBadge(isDark, timeLabel),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      _halfAvatar + 14,
                      16,
                      16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildNoticeTitle(context, isDark, noticeTitle),
                        if (reportedName.isNotEmpty &&
                            !noticeTitle.contains(reportedName)) ...[
                          const SizedBox(height: 10),
                          Center(
                            child: _buildReportedEntityBadge(
                              context,
                              isDark,
                              name: reportedName,
                              label: badgeLabel,
                              icon: badgeIcon,
                            ),
                          ),
                        ],
                        if (noticeBody.isNotEmpty) ...[
                          SizedBox(
                            height: (reportedName.isNotEmpty &&
                                    !noticeTitle.contains(reportedName))
                                ? 10
                                : 16,
                          ),
                          _buildNoticeContent(context, isDark, noticeBody),
                        ],
                        if ((specialtyName.isNotEmpty &&
                                specialtyName != reportedName) ||
                            supervisorName.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          _buildDetailsBox(
                            context,
                            isDark,
                            specialtyName: specialtyName,
                            supervisorName: supervisorName,
                            reportedName: reportedName,
                          ),
                        ],
                        if (onActionTap != null && !isReadOnly) ...[
                          const SizedBox(height: 14),
                          _buildActionButton(context, isDark),
                        ],
                        const SizedBox(height: 14),
                        _buildSecurityFooter(context, isDark),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: -_halfAvatar,
            child: _buildOverhangingAvatar(
              context,
              isDark,
              avatarPath: targetAvatar,
              badgeIcon: statusBadge.icon,
              badgeColor: statusBadge.color,
            ),
          ),
        ],
      ),
    );
  }

  String _resolveTargetAvatar(Map? meta, Map<String, dynamic> msg) {
    final host = WPChatHostConfig.instance;
    final candidates = [
      meta?['target_avatar'],
      meta?['reported_avatar'],
      meta?['specialty_avatar'],
      msg['target_avatar'],
      msg['reported_avatar'],
      meta?['avatar'],
    ];
    for (final c in candidates) {
      final s = (c ?? '').toString().trim();
      if (s.isNotEmpty &&
          !s.contains('administrator-logo') &&
          !s.contains('tamanina-logo') &&
          !s.contains('tamanina-color-icon')) {
        return host.resolveAvatar(s);
      }
    }
    return host.defaultMaleAvatar;
  }

  /// حسم أيقونة ولون شارة القرار الإداري بشكل موحد بين كارت المحادثة وكروت الإشعارات
  static ({IconData icon, Color color}) resolveDecisionBadge({
    String? actionType,
    String? autoType,
    String title = '',
    String content = '',
    bool isReassurance = false,
    bool isDark = false,
  }) {
    final String normAction = (actionType ?? '').trim().toLowerCase();
    final String normAuto = (autoType ?? '').trim().toLowerCase();
    final String normTitle = title.trim();
    final String normContent = content.trim();

    if (normAuto == 'verification_approved' ||
        normTitle.contains('توثيق') ||
        normContent.contains('اعتماد وتنشيط التوثيق') ||
        normContent.contains('التوثيق الرسمي')) {
      return (icon: Icons.verified_rounded, color: const Color(0xFF2E7D32));
    }

    if (normAction == 'specialty_approved' ||
        normAction == 'specialty_edit_approved' ||
        normTitle.contains('اعتماد') ||
        normContent.contains('تم اعتماد') ||
        normContent.contains('اعتماد تخصص')) {
      return (icon: Icons.task_alt_rounded, color: const Color(0xFF2E7D32));
    }

    if (normAuto == 'reassurance_action' ||
        normAction == 'reassurance_action' ||
        normAction == 'support_reassurance' ||
        normTitle.toLowerCase() == 'support_reassurance' ||
        normTitle.contains('تفريغ') ||
        normTitle.contains('إسقاط') ||
        normContent.contains('إسقاط وتفريغ') ||
        normContent.contains('مرحباً بك في أسرة طمأنينة')) {
      return (
        icon: Icons.favorite_rounded,
        color: const Color(0xFFEC4899),
      );
    }

    if (normAction == 'specialty_revision' ||
        normAction.contains('revision') ||
        normAction.contains('edit') ||
        normTitle.contains('تعديل') ||
        normTitle.contains('توجيه') ||
        normContent.contains('توجيه إرشادي لاستكمال معايير التخصص') ||
        normContent.contains('تعديل بيانات') ||
        normContent.contains('يرجى العمل على تعديل')) {
      return (
        icon: Icons.edit_note_rounded,
        color: isDark ? WPChatColors.darkChampagneBright : const Color(0xFFD4AF37),
      );
    }

    if (normAction == 'specialty_rejected' ||
        normTitle.contains('رفض') ||
        normTitle.contains('إيقاف') ||
        normTitle.contains('حظر') ||
        normTitle.contains('تحذير') ||
        normTitle.contains('إنذار') ||
        normContent.contains('رفض') ||
        normContent.contains('إيقاف') ||
        normContent.contains('حظر') ||
        normContent.contains('تحذير') ||
        normContent.contains('إنذار')) {
      return (icon: Icons.gavel_rounded, color: const Color(0xFFD32F2F));
    }

    if (isReassurance) {
      return (
        icon: Icons.favorite_rounded,
        color: const Color(0xFFEC4899),
      );
    }

    return (icon: Icons.gavel_rounded, color: const Color(0xFFD32F2F));
  }

  ({IconData icon, Color color}) _resolveStatusBadge({
    required Map? meta,
    required String noticeTitle,
    required String rawContent,
    required bool isSpecialtyApproval,
    required bool isSpecialtyRevision,
    required bool isSpecialtyRejection,
    required bool isVerification,
    required bool isReassurance,
    required bool isDark,
  }) {
    if (isVerification) {
      return (icon: Icons.verified_rounded, color: const Color(0xFF2E7D32));
    }
    if (isSpecialtyApproval) {
      return (icon: Icons.task_alt_rounded, color: const Color(0xFF2E7D32));
    }
    if (isSpecialtyRevision) {
      return (
        icon: Icons.edit_note_rounded,
        color: isDark ? WPChatColors.darkChampagneBright : const Color(0xFFD4AF37),
      );
    }
    if (isSpecialtyRejection) {
      return (icon: Icons.gavel_rounded, color: const Color(0xFFD32F2F));
    }

    return resolveDecisionBadge(
      actionType: meta?['action_type']?.toString(),
      autoType: meta?['auto_type']?.toString(),
      title: noticeTitle,
      content: rawContent,
      isReassurance: isReassurance,
      isDark: isDark,
    );
  }

  Widget _buildOverhangingAvatar(
    BuildContext context,
    bool isDark, {
    required String avatarPath,
    required IconData badgeIcon,
    required Color badgeColor,
  }) {
    final bool isNetwork =
        avatarPath.startsWith('http://') || avatarPath.startsWith('https://');
    final fallback = WPChatHostConfig.instance.defaultMaleAvatar;

    return SizedBox(
      width: _avatarDiameter,
      height: _avatarDiameter,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: _avatarDiameter,
            height: _avatarDiameter,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? const Color(0xFF222326) : const Color(0xFFFFFDF8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            foregroundDecoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.14)
                    : const Color(0xFFE2D8C5),
                width: 2.0,
              ),
            ),
            padding: const EdgeInsets.all(2.5),
            child: ClipOval(
              child: isNetwork
                  ? CachedNetworkImage(
                      imageUrl: avatarPath,
                      fit: BoxFit.cover,
                      width: _avatarDiameter,
                      height: _avatarDiameter,
                      memCacheWidth: 240,
                      fadeInDuration: Duration.zero,
                      fadeOutDuration: Duration.zero,
                      placeholderFadeInDuration: Duration.zero,
                      errorWidget: (_, __, ___) => Image.asset(
                        fallback.startsWith('assets/')
                            ? fallback
                            : 'assets/images/administrator-logo-color-monochrome.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.person_rounded,
                          color: Color(0xFFD4AF37),
                          size: 36,
                        ),
                      ),
                    )
                  : Image.asset(
                      avatarPath,
                      fit: BoxFit.cover,
                      width: _avatarDiameter,
                      height: _avatarDiameter,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.person_rounded,
                        color: Color(0xFFD4AF37),
                        size: 36,
                      ),
                    ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: badgeColor,
                border: Border.all(
                  color: isDark ? const Color(0xFF222326) : Colors.white,
                  width: 2.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 1.5),
                  ),
                ],
              ),
              child: Icon(badgeIcon, color: Colors.white, size: 14.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeStyleTimeBadge(bool isDark, String timeLabel) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        timeLabel,
        style: TextStyle(
          color: isDark ? Colors.white60 : const Color(0xFF7A8B94),
          fontSize: 11,
          fontWeight: FontWeight.w600,
          fontFamily: 'DINNextLTArabicRegular',
        ),
      ),
    );
  }

  Widget _buildReportedEntityBadge(
    BuildContext context,
    bool isDark, {
    required String name,
    required String label,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isDark
            ? WPChatColors.darkElevatedSurface
            : const Color(0xFFB3924B).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: isDark ? const Color(0xFF3B92AC) : const Color(0xFF8A6D2B),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: isDark
                    ? WPChatColors.darkChampagneBright
                    : const Color(0xFF8A6D2B),
                fontFamily: 'DINNextLTArabicRegular',
              ),
            ),
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w900,
                color: isDark
                    ? WPChatColors.darkTextPrimary
                    : WPChatColors.brandDeepTeal,
                fontFamily: 'DINNextLTArabicRegular',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoticeTitle(BuildContext context, bool isDark, String title) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 15.0,
        fontWeight: FontWeight.w800,
        color: isDark
            ? WPChatColors.darkChampagneBright
            : WPChatColors.brandDeepTeal,
        fontFamily: 'DINNextLTArabicRegular',
        height: 1.4,
      ),
    );
  }

  Widget _buildNoticeContent(
    BuildContext context,
    bool isDark,
    String content,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDark
            ? WPChatColors.darkElevatedSurface
            : Colors.white.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : const Color(0xFFB3924B).withValues(alpha: 0.16),
        ),
      ),
      child: Text.rich(
        TextSpan(children: _parseFormattedSpans(content, isDark)),
        textAlign: TextAlign.start,
        style: TextStyle(
          color: isDark
              ? WPChatColors.darkTextPrimary.withValues(alpha: 0.90)
              : const Color(0xFF334155),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          fontFamily: 'DINNextLTArabicRegular',
          height: 1.6,
        ),
      ),
    );
  }

  List<TextSpan> _parseFormattedSpans(String text, bool isDark) {
    if (!text.contains('**')) {
      return [TextSpan(text: text)];
    }
    final List<TextSpan> spans = [];
    final parts = text.split('**');
    for (int i = 0; i < parts.length; i++) {
      if (parts[i].isEmpty) continue;
      final bool isBold = (i % 2 == 1);
      spans.add(
        TextSpan(
          text: parts[i],
          style: TextStyle(
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
            color: isBold
                ? (isDark
                      ? WPChatColors.darkChampagneBright
                      : WPChatColors.brandDeepTeal)
                : (isDark
                      ? WPChatColors.darkTextPrimary.withValues(alpha: 0.90)
                      : const Color(0xFF334155)),
          ),
        ),
      );
    }
    return spans;
  }

  Widget _buildDetailsBox(
    BuildContext context,
    bool isDark, {
    required String specialtyName,
    required String supervisorName,
    String? reportedName,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? WPChatColors.darkCardSurface : const Color(0xFFF4EFE6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : const Color(0xFFB3924B).withValues(alpha: 0.09),
        ),
      ),
      child: Column(
        children: [
          if (specialtyName.isNotEmpty && specialtyName != reportedName) ...[
            _buildDetailRow('التخصص المعني:', specialtyName, isDark),
            if (supervisorName.isNotEmpty) const SizedBox(height: 6),
          ],
          if (supervisorName.isNotEmpty)
            _buildDetailRow('المشرف المعتمد:', supervisorName, isDark),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, bool isDark) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isDark
                ? WPChatColors.darkChampagneMuted
                : const Color(0xFF8A6D2B),
            fontFamily: 'DINNextLTArabicRegular',
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? WPChatColors.darkTextPrimary
                  : const Color(0xFF2D3748),
              fontFamily: 'DINNextLTArabicRegular',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, bool isDark) {
    return InkWell(
      onTap: onActionTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            colors: isDark
                ? const [
                    Color(0xFF3B92AC),
                    WPChatColors.brandTealDark,
                  ]
                : const [WPChatColors.brandTeal, WPChatColors.brandTealDark],
          ),
          boxShadow: isDark
              ? const []
              : [
                  BoxShadow(
                    color: WPChatColors.brandTeal.withValues(alpha: 0.28),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              color: Colors.white,
              size: 18,
            ),
            SizedBox(width: 8),
            Text(
              'متابعة الإجراء الإداري',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w800,
                fontFamily: 'DINNextLTArabicRegular',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityFooter(BuildContext context, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.verified_user_rounded,
          size: 13,
          color: isDark ? Colors.white38 : const Color(0xFF94A3B8),
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            'إشعار رسمي صادر ومعتمد من إدارة منظومة طمأنينة 🤍',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white38 : const Color(0xFF94A3B8),
              fontFamily: 'DINNextLTArabicRegular',
            ),
          ),
        ),
      ],
    );
  }
}
