import 'package:flutter/material.dart';
import '../chat_host_config.dart';
import '../chat_theme.dart';
import '../chat_user_avatar.dart';
import 'chat_specialist_joined_card.dart';

/// كارت انطلاق المحادثة التأسيسي التفاعلي في بداية الاستشارة أو محادثة الإدارة
class ChatConversationStartedCard extends StatelessWidget {
  final Map<String, dynamic> message;
  final List<Map<String, String>> contacts;
  final bool isReadOnly;
  final bool isAnonymous;
  final String? clientName;
  final String? clientAvatar;

  const ChatConversationStartedCard({
    super.key,
    required this.message,
    this.contacts = const [],
    this.isReadOnly = false,
    this.isAnonymous = false,
    this.clientName,
    this.clientAvatar,
  });

  static bool _isTruthy(dynamic v) =>
      v == true || v == 1 || v == '1' || v == 'true';

  Map<String, dynamic> _resolveOpener() {
    final host = WPChatHostConfig.instance;
    final meta = message['metadata'] is Map ? message['metadata'] as Map : null;
    final bool effectiveAnonymous =
        isAnonymous ||
        _isTruthy(meta?['is_anonymous']) ||
        _isTruthy(meta?['isAnonymous']) ||
        _isTruthy(message['is_anonymous']) ||
        _isTruthy(message['isAnonymous']);

    final String name = effectiveAnonymous
        ? 'مجهول الهوية'
        : (meta?['client_name'] ??
                message['clientName'] ??
                message['userName'] ??
                (clientName != null && clientName!.isNotEmpty
                    ? clientName
                    : null) ??
                'المستخدم')
            .toString()
            .trim();

    final String rawAvatar = effectiveAnonymous
        ? host.anonymousAvatar
        : (meta?['client_avatar'] ??
                meta?['user_avatar'] ??
                message['clientAvatar'] ??
                message['userAvatar'] ??
                (clientAvatar != null && clientAvatar!.isNotEmpty
                    ? clientAvatar
                    : null) ??
                '')
            .toString()
            .trim();

    final String clientGender =
        meta?['gender']?.toString() ??
        meta?['client_gender']?.toString() ??
        message['senderGender']?.toString() ??
        message['client_gender']?.toString() ??
        host.getCurrentUserGender() ??
        'male';

    final String resolvedAvatar = effectiveAnonymous
        ? host.anonymousAvatar
        : host.resolveAvatar(
            rawAvatar,
            gender: clientGender,
          );

    return {
      'id': effectiveAnonymous ? null : (meta?['client_id'] ?? message['client_id']),
      'name': name,
      'avatar': resolvedAvatar,
      'gender': effectiveAnonymous ? null : clientGender,
      'isOpener': true,
      'isAnonymous': effectiveAnonymous,
    };
  }

  List<Map<String, dynamic>> _resolveSpecialists() {
    final List<Map<String, dynamic>> result = [];
    final meta = message['metadata'] is Map ? message['metadata'] as Map : null;
    final text = (message['text'] ?? message['content'] ?? '').toString().trim();
    final opener = _resolveOpener();
    final String openerName = opener['name'].toString().trim();

    bool isOpenerName(String n) {
      return openerName.isNotEmpty && n.trim() == openerName;
    }

    bool isExcludedName(String n) {
      if (isOpenerName(n)) return true;
      final clean = n.replaceAll('*', '').trim();
      return clean.isEmpty ||
          clean == 'إدارة طمأنينة' ||
          clean == 'منظومة طمأنينة' ||
          clean == 'منظومة طمأنينة 🌸' ||
          clean == 'المشرف العام' ||
          clean == 'الدعم الفني' ||
          clean == 'المتخصص' ||
          clean == 'المستخدم';
    }

    final dynamic initialExpertsRaw =
        meta?['initial_experts'] ?? message['initial_experts'];
    if (initialExpertsRaw is List && initialExpertsRaw.isNotEmpty) {
      for (final exp in initialExpertsRaw) {
        if (exp is Map) {
          final name =
              (exp['name'] ?? exp['expert_name'] ?? '').toString().trim();
          if (name.isNotEmpty && !isExcludedName(name)) {
            final rawAv = exp['avatar'] ?? exp['imageUrl'] ?? exp['image'];
            result.add({
              'id': exp['profile_id'] ?? exp['id'] ?? exp['user_id'],
              'name': name,
              'avatar': rawAv?.toString(),
            });
          }
        }
      }
      if (result.isNotEmpty) return _enrichWithContacts(result);
    }

    final dynamic expertsListRaw = meta?['experts'] ?? message['experts'];
    if (expertsListRaw is List && expertsListRaw.isNotEmpty) {
      for (final exp in expertsListRaw) {
        if (exp is Map) {
          final name =
              (exp['name'] ?? exp['expert_name'] ?? '').toString().trim();
          if (name.isNotEmpty && !isExcludedName(name)) {
            final rawAv =
                exp['avatar'] ?? exp['expert_avatar'] ?? exp['imageUrl'];
            result.add({
              'id': exp['id'] ?? exp['expert_id'],
              'name': name,
              'avatar': rawAv?.toString(),
            });
          }
        }
      }
      if (result.isNotEmpty) return _enrichWithContacts(result);
    }

    final singleName =
        (meta?['expert_name'] ?? message['expert_name'])?.toString().trim();
    if (singleName != null &&
        singleName.isNotEmpty &&
        !isExcludedName(singleName)) {
      result.add({
        'id': meta?['expert_id'] ?? message['expert_id'],
        'name': singleName,
        'avatar': (meta?['expert_avatar'] ?? message['expert_avatar'])?.toString(),
      });
      return _enrichWithContacts(result);
    }

    if (text.contains('بمشاركة ')) {
      final startIndex = text.indexOf('بمشاركة ') + 'بمشاركة '.length;
      String namesPart = text.substring(startIndex);
      namesPart = namesPart.replaceAll(RegExp(r'[\s\.🤍❤️]+$'), '').trim();
      final parts = namesPart.split(RegExp(r'\s+و\s+|\s*,\s*|\s*،\s*'));
      for (final p in parts) {
        final cleanPart = p.replaceAll('*', '').trim();
        if (cleanPart.isNotEmpty && !isExcludedName(cleanPart)) {
          result.add({'name': cleanPart});
        }
      }
      if (result.isNotEmpty) return _enrichWithContacts(result);
    }

    if (result.isEmpty && contacts.isNotEmpty) {
      for (final c in contacts) {
        final cName = c['name']?.trim() ?? '';
        if (cName.isNotEmpty &&
            !isExcludedName(cName) &&
            c['id'] != 'support') {
          result.add({
            'id': c['id'],
            'name': cName,
            'avatar': c['avatar'],
          });
        }
      }
    }

    return _enrichWithContacts(result);
  }

  List<Map<String, dynamic>> _enrichWithContacts(
    List<Map<String, dynamic>> specialists,
  ) {
    final host = WPChatHostConfig.instance;
    return specialists.map((exp) {
      final name = exp['name']?.toString() ?? 'المتخصص';
      dynamic id = exp['id'];
      String? avatar = exp['avatar']?.toString();

      if (id == null || avatar == null || avatar.trim().isEmpty) {
        final match = contacts.firstWhere(
          (c) =>
              (id != null && c['id']?.toString() == id.toString()) ||
              c['name'] == name,
          orElse: () => {},
        );
        if (match.isNotEmpty) {
          id ??= match['id'];
          if (avatar == null || avatar.trim().isEmpty) {
            avatar = match['avatar'];
          }
        }
      }

      avatar = host.resolveAvatar(avatar);

      return {'id': id, 'name': name, 'avatar': avatar, 'isClient': false};
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color cardBgColor = isDark
        ? WPChatColors.darkCardSurface
        : const Color(0xFFF6F4EB);
    final opener = _resolveOpener();
    final specialists = _resolveSpecialists();
    final List<Map<String, dynamic>> allParticipants = [opener, ...specialists];

    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(20),
          border: null,
          boxShadow: isDark
              ? const []
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (allParticipants.length > 1)
              _buildStackedAvatars(
                context,
                allParticipants,
                isDark,
                cardBgColor,
              )
            else
              _buildSingleAvatar(context, opener, isDark),
            const SizedBox(width: 10),
            Flexible(
              child: _buildTextContent(context, opener, specialists, isDark),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSingleAvatar(
    BuildContext context,
    Map<String, dynamic> participant,
    bool isDark,
  ) {
    final host = WPChatHostConfig.instance;
    final name = participant['name']?.toString() ?? '';
    final avatar = participant['avatar']?.toString() ?? '';
    final bool isOpener = participant['isOpener'] == true;
    final bool isAnonOpener = participant['isAnonymous'] == true;

    return InkWell(
      onTap: isOpener
          ? ((!isAnonOpener && host.openClientProfile != null)
              ? () {
                  final participantId = participant['id'] is int
                      ? participant['id'] as int
                      : int.tryParse(participant['id']?.toString() ?? '');
                  host.openClientProfile!(
                    context,
                    clientId: participantId,
                    clientName: name,
                    avatarUrl: avatar,
                  );
                }
              : null)
          : () => ChatSpecialistJoinedCard.navigateToExpertProfile(
                context,
                expertId: participant['id'],
                expertName: name,
                avatarUrl: avatar,
                contacts: contacts,
              ),
      borderRadius: BorderRadius.circular(22),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.08),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ChatUserAvatar(
          imageUrl: avatar,
          gender: isOpener ? participant['gender']?.toString() : null,
          size: 32,
          isExpert: !isOpener,
          borderWidth: 0,
        ),
      ),
    );
  }

  Widget _buildStackedAvatars(
    BuildContext context,
    List<Map<String, dynamic>> participants,
    bool isDark,
    Color cardBgColor,
  ) {
    final visible = participants.take(3).toList();
    const double avatarSize = 30.0;
    const double borderWidth = 2.2;
    const double overlapOffset = 20.0;
    const double itemOuterSize = avatarSize + (borderWidth * 2);
    final totalWidth = itemOuterSize + (visible.length - 1) * overlapOffset;

    return SizedBox(
      width: totalWidth,
      height: itemOuterSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (int i = 0; i < visible.length; i++)
            Positioned(
              right: i * overlapOffset,
              child: InkWell(
                onTap: visible[i]['isOpener'] == true
                    ? null
                    : () => ChatSpecialistJoinedCard.navigateToExpertProfile(
                          context,
                          expertId: visible[i]['id'],
                          expertName: visible[i]['name']?.toString() ?? 'المتخصص',
                          avatarUrl: visible[i]['avatar']?.toString(),
                          contacts: contacts,
                        ),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  decoration: BoxDecoration(
                    color: cardBgColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: cardBgColor,
                      width: borderWidth,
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
                    imageUrl: visible[i]['avatar']?.toString() ?? '',
                    gender: visible[i]['isOpener'] == true
                        ? visible[i]['gender']?.toString()
                        : null,
                    size: avatarSize,
                    isExpert: visible[i]['isOpener'] != true,
                    borderWidth: 0,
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
    Map<String, dynamic> opener,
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

    final rawText =
        (message['text'] ?? message['content'] ?? '').toString().trim();
    final List<InlineSpan> spans = [];
    final String openerName = opener['name']?.toString() ?? 'صاحب الاستشارة';

    if (opener['isAnonymous'] != true &&
        rawText.contains('معك') &&
        !rawText.contains('بمشاركة ')) {
      spans.add(
        TextSpan(
          text: rawText.replaceAll(RegExp(r'[\.🤍❤️]'), '').trim(),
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

    if (specialists.isEmpty) {
      final fallbackContact = contacts.firstWhere(
        (c) =>
            c['id'] != 'support' &&
            c['name'] != null &&
            c['name']!.trim().isNotEmpty &&
            c['name'] != openerName,
        orElse: () => {},
      );
      if (fallbackContact.isNotEmpty) {
        final String fallbackName =
            host.formatParticipantShortName(fallbackContact['name']!);
        spans.add(
          TextSpan(
            text: 'بدأت المحادثة بمشاركة ',
            style: TextStyle(
              color: baseTextColor,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              fontFamily: 'DINNextLTArabicRegular',
            ),
          ),
        );
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () => ChatSpecialistJoinedCard.navigateToExpertProfile(
                context,
                expertId: fallbackContact['id'],
                expertName: fallbackContact['name']!,
                avatarUrl: fallbackContact['avatar']?.toString(),
                contacts: contacts,
              ),
              child: Text(
                fallbackName,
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
      } else {
        spans.add(
          TextSpan(
            text: 'بدأت المحادثة بمشاركة ',
            style: TextStyle(
              color: baseTextColor,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              fontFamily: 'DINNextLTArabicRegular',
            ),
          ),
        );
        spans.add(
          TextSpan(
            text: openerName,
            style: TextStyle(
              color: linkColor,
              fontSize: 13,
              fontWeight: FontWeight.w800,
              fontFamily: 'DINNextLTArabicRegular',
            ),
          ),
        );
      }
      return Text.rich(TextSpan(children: spans), textAlign: TextAlign.start);
    }

    String prefix = 'بدأت المحادثة بواسطة ';
    if (isReadOnly) {
      prefix = 'قام $openerName بفتح هذه المحادثة بمشاركة ';
    } else if (rawText.contains('بواسطة ')) {
      prefix = 'بدأت المحادثة بواسطة $openerName بمشاركة ';
    } else {
      prefix = 'بدأت المحادثة بمشاركة ';
    }

    spans.add(
      TextSpan(
        text: prefix,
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
            onTap: () => ChatSpecialistJoinedCard.navigateToExpertProfile(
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

    return Text.rich(TextSpan(children: spans), textAlign: TextAlign.start);
  }
}
