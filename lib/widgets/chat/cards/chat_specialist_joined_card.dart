import 'package:flutter/material.dart';
import '../chat_host_config.dart';
import '../chat_theme.dart';
import '../chat_user_avatar.dart';

/// كارت انضمام المتخصصين الموحد والتفاعلي في المحادثة
class ChatSpecialistJoinedCard extends StatelessWidget {
  final Map<String, dynamic> message;
  final List<Map<String, String>> contacts;
  final bool isReadOnly;
  final String? clientName;
  final bool isAnonymous;

  const ChatSpecialistJoinedCard({
    super.key,
    required this.message,
    this.contacts = const [],
    this.isReadOnly = false,
    this.clientName,
    this.isAnonymous = false,
  });

  List<Map<String, dynamic>> _resolveSpecialists() {
    final List<Map<String, dynamic>> result = [];
    final meta = message['metadata'] is Map ? message['metadata'] as Map : null;
    final host = WPChatHostConfig.instance;

    if (meta?['experts'] is List && (meta!['experts'] as List).isNotEmpty) {
      for (final exp in meta['experts']) {
        if (exp is Map) {
          final name =
              (exp['name'] ?? exp['expert_name'] ?? '').toString().trim();
          if (name.isNotEmpty) {
            result.add({
              'id': exp['id'] ?? exp['expert_id'],
              'name': name,
              'avatar': exp['avatar'] ?? exp['expert_avatar'] ?? exp['imageUrl'],
            });
          }
        }
      }
      if (result.isNotEmpty) return result;
    }

    final singleName =
        (message['expert_name'] ??
                meta?['expert_name'] ??
                message['withdrawn_expert_name'] ??
                meta?['withdrawn_expert_name'])
            ?.toString()
            .trim();

    if (singleName != null && singleName.isNotEmpty) {
      result.add({
        'id': message['expert_id'] ?? meta?['expert_id'],
        'name': singleName,
        'avatar': message['expert_avatar'] ?? meta?['expert_avatar'],
      });
      return result;
    }

    final text = (message['text'] ?? message['content'] ?? '').toString();
    final joinRegex = RegExp(
      r'(?:انضم|إنضم|انضمام|استدعاء|إضافة)\s+(?:المتخصصين?|تخصصك?)?\s*([^\s]+(?:\s+[^\s]+)*?)\s+(?:إلى|للمشاركة|لمتابعة|في)',
    );
    final match = joinRegex.firstMatch(text);
    if (match != null) {
      final rawNames = match.group(1)?.trim() ?? '';
      final parts = rawNames.split(RegExp(r'\s+و\s*|,\s*|،\s*'));
      for (final p in parts) {
        final cleanPart = p.replaceAll('*', '').trim();
        if (cleanPart.isNotEmpty) {
          result.add({'name': cleanPart});
        }
      }
    }

    if (result.isEmpty) {
      final String sRole =
          (message['sender_role'] ?? message['sender_type'] ?? '')
              .toString()
              .toLowerCase();
      final bool isExpertSenderRole = sRole == 'expert' ||
          (sRole != 'supervisor' &&
              sRole != 'admin' &&
              sRole != 'platform' &&
              sRole != 'system');
      final fallbackName = (isExpertSenderRole &&
              message['senderName'] != null &&
              message['senderName'] != 'النظام' &&
              message['senderName'] != 'إدارة طمأنينة' &&
              message['senderName'].toString().trim().isNotEmpty)
          ? message['senderName'].toString()
          : 'المتخصص';
      result.add({
        'name': fallbackName,
        'avatar': message['expert_avatar'] ??
            host.resolveExpertAvatar(null, name: fallbackName),
      });
    }

    return result;
  }

  /// الانتقال إلى صفحة معلومات الخبير عبر التهيئة المحقونة من التطبيق المضيف
  static void navigateToExpertProfile(
    BuildContext context, {
    required dynamic expertId,
    required String expertName,
    String? avatarUrl,
    List<Map<String, String>> contacts = const [],
  }) {
    WPChatHostConfig.instance.openExpertProfile?.call(
      context,
      expertId: expertId,
      expertName: expertName,
      avatarUrl: avatarUrl,
      contacts: contacts,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final specialists = _resolveSpecialists();
    if (specialists.isEmpty) return const SizedBox.shrink();

    final bool isMulti = specialists.length > 1;

    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isDark
              ? WPChatColors.darkCardSurface
              : const Color(0xFFF6F4EB),
          borderRadius: BorderRadius.circular(20),
          border: null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (isMulti)
              _buildStackedAvatars(context, specialists, isDark)
            else
              _buildSingleAvatar(context, specialists.first, isDark),
            const SizedBox(width: 10),
            Flexible(child: _buildTextContent(context, specialists, isDark)),
          ],
        ),
      ),
    );
  }

  Widget _buildSingleAvatar(
    BuildContext context,
    Map<String, dynamic> expert,
    bool isDark,
  ) {
    final host = WPChatHostConfig.instance;
    final name = expert['name']?.toString() ?? 'المتخصص';
    final avatar = expert['avatar']?.toString();

    final resolvedAvatar = (avatar != null && avatar.isNotEmpty)
        ? avatar
        : host.resolveExpertAvatar(
            null,
            name: name,
            contacts: contacts,
          );

    return InkWell(
      onTap: () => navigateToExpertProfile(
        context,
        expertId: expert['id'],
        expertName: name,
        avatarUrl: resolvedAvatar,
        contacts: contacts,
      ),
      borderRadius: BorderRadius.circular(22),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark ? WPChatColors.darkElevatedSurface : Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.08),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ChatUserAvatar(
          imageUrl: resolvedAvatar,
          size: 38,
          isExpert: true,
        ),
      ),
    );
  }

  Widget _buildStackedAvatars(
    BuildContext context,
    List<Map<String, dynamic>> experts,
    bool isDark,
  ) {
    final host = WPChatHostConfig.instance;
    final visibleExperts = experts.take(3).toList();
    const double avatarSize = 36.0;
    const double overlapOffset = 22.0;
    final totalWidth = avatarSize + (visibleExperts.length - 1) * overlapOffset;

    return SizedBox(
      width: totalWidth,
      height: avatarSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (int i = 0; i < visibleExperts.length; i++)
            Positioned(
              right: i * overlapOffset,
              child: InkWell(
                onTap: () => navigateToExpertProfile(
                  context,
                  expertId: visibleExperts[i]['id'],
                  expertName: visibleExperts[i]['name']?.toString() ?? 'المتخصص',
                  avatarUrl: visibleExperts[i]['avatar']?.toString(),
                  contacts: contacts,
                ),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? WPChatColors.darkElevatedSurface
                          : Colors.white,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: isDark ? 0.25 : 0.08,
                        ),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: ChatUserAvatar(
                    imageUrl: (visibleExperts[i]['avatar'] != null &&
                            visibleExperts[i]['avatar'].toString().isNotEmpty)
                        ? visibleExperts[i]['avatar'].toString()
                        : host.resolveExpertAvatar(
                            null,
                            name: visibleExperts[i]['name']?.toString(),
                            contacts: contacts,
                          ),
                    size: avatarSize,
                    isExpert: true,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTextContent(
    BuildContext context,
    List<Map<String, dynamic>> specialists,
    bool isDark,
  ) {
    final host = WPChatHostConfig.instance;
    final Color baseTextColor =
        isDark ? WPChatColors.darkTextSecondary : const Color(0xFF4A5568);
    final Color linkColor =
        isDark ? WPChatColors.darkChampagneBright : WPChatColors.brandDeepTeal;
    final Color linkUnderlineColor = isDark
        ? WPChatColors.darkGoldenPrimary.withValues(alpha: 0.40)
        : const Color(0x401E5B75);

    final List<InlineSpan> spans = [];

    bool isTruthy(dynamic v) =>
        v == true || v == 1 || v == '1' || v == 'true';
    final meta = message['metadata'] is Map ? message['metadata'] as Map : null;
    final bool effectiveAnonymous = isAnonymous ||
        isTruthy(meta?['is_anonymous']) ||
        isTruthy(meta?['isAnonymous']) ||
        isTruthy(message['is_anonymous']) ||
        isTruthy(message['isAnonymous']);
    final String effectiveClient = effectiveAnonymous
        ? 'مجهول الهوية'
        : ((clientName != null && clientName!.trim().isNotEmpty)
            ? clientName!.trim()
            : 'صاحب الاستشارة');
    spans.add(
      TextSpan(
        text: isReadOnly ? 'قام $effectiveClient بإضافة ' : 'إنضم ',
        style: TextStyle(
          color: baseTextColor,
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          fontFamily: 'DINNextLTArabicRegular',
        ),
      ),
    );

    for (int i = 0; i < specialists.length; i++) {
      final exp = specialists[i];
      final rawName = exp['name']?.toString() ?? 'المتخصص';
      final shortName = host.formatParticipantShortName(rawName);

      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.baseline,
          baseline: TextBaseline.alphabetic,
          child: GestureDetector(
            onTap: () => navigateToExpertProfile(
              context,
              expertId: exp['id'],
              expertName: rawName,
              avatarUrl: exp['avatar']?.toString(),
              contacts: contacts,
            ),
            child: Text(
              shortName,
              style: TextStyle(
                color: linkColor,
                fontSize: 13,
                fontWeight: FontWeight.w800,
                fontFamily: 'DINNextLTArabicRegular',
                decoration: TextDecoration.underline,
                decorationColor: linkUnderlineColor,
              ),
            ),
          ),
        ),
      );

      if (i < specialists.length - 1) {
        spans.add(
          TextSpan(
            text: ' و ',
            style: TextStyle(
              color: baseTextColor,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              fontFamily: 'DINNextLTArabicRegular',
            ),
          ),
        );
      }
    }

    spans.add(
      TextSpan(
        text: isReadOnly ? ' لمتابعة المحادثة' : ' إلى المحادثة',
        style: TextStyle(
          color: baseTextColor,
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          fontFamily: 'DINNextLTArabicRegular',
        ),
      ),
    );

    return Text.rich(TextSpan(children: spans), textAlign: TextAlign.start);
  }
}
