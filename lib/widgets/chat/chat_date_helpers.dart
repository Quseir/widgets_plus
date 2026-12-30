import 'package:flutter/material.dart';
import 'chat_theme.dart';

/// ودجت شارة التاريخ العائمة (Date Pill) في المحادثة
class DatePill extends StatelessWidget {
  final String date;
  const DatePill({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? WPChatColors.darkCardSurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: isDark ? Border.all(color: WPChatColors.darkBorder) : null,
        boxShadow: isDark
            ? const []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
      ),
      child: Text(
        date,
        style: TextStyle(
          color: isDark ? WPChatColors.darkTextSecondary : const Color(0xFF54656F),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/// ودجت شارة طلب الرسائل السابقة الأقدم (Load Older Messages Pill)
class LoadOlderMessagesPill extends StatelessWidget {
  final VoidCallback onTap;
  final bool isLoading;

  const LoadOlderMessagesPill({
    super.key,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color accentColor =
        isDark ? WPChatColors.darkGoldenPrimary : WPChatColors.brandTeal;
    return Center(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: isDark ? WPChatColors.darkCardSurface : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: isDark ? Border.all(color: WPChatColors.darkBorder) : null,
              boxShadow: isDark
                  ? const []
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isLoading) ...[
                  SizedBox(
                    width: 13,
                    height: 13,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                ] else ...[
                  Icon(
                    Icons.history_rounded,
                    size: 15,
                    color: accentColor,
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  isLoading
                      ? 'جاري جلب الرسائل السابقة...'
                      : 'أنقر للحصول على الرسائل الأقدم',
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// مساعدات معالجة وفرز التواريخ ورسائل المحادثة الموحدة
class ChatDateHelpers {
  static const Duration messageEditWindow = Duration(minutes: 7);

  static DateTime? _parseServerDateTime(dynamic raw) {
    if (raw == null) return null;
    final s = raw.toString().trim();
    if (s.isEmpty || (!s.contains('-') && !s.contains('/'))) return null;
    String normalized = s.contains('T') ? s : s.replaceAll(' ', 'T');
    final bool hasTimezone = normalized.endsWith('Z') ||
        normalized.endsWith('z') ||
        RegExp(r'[+-]\d{2}:?\d{2}$').hasMatch(normalized);
    if (!hasTimezone && normalized.contains('T')) {
      normalized = '${normalized}Z';
    }
    final p = DateTime.tryParse(normalized);
    if (p != null && p.year > 1970) {
      return p.toLocal();
    }
    return null;
  }

  static DateTime? extractExactCreatedAt(Map<String, dynamic> msg) {
    final fromCreated = _parseServerDateTime(msg['created_at']);
    if (fromCreated != null) return fromCreated;
    if (msg['dateTime'] is DateTime) {
      final dt = msg['dateTime'] as DateTime;
      if (dt.year > 1970) return dt.toLocal();
    }
    return _parseServerDateTime(msg['time']);
  }

  static bool canEditMessage(Map<String, dynamic> msg) {
    final meta = msg['metadata'] is Map ? msg['metadata'] as Map : null;
    if (msg['is_deleted'] == true || meta?['is_deleted'] == true) {
      return false;
    }
    final int editCount = int.tryParse(
          (msg['edit_count'] ?? meta?['edit_count'] ?? '0').toString(),
        ) ??
        0;
    final bool alreadyEdited = msg['is_edited'] == true ||
        meta?['is_edited'] == true ||
        editCount >= 1;
    if (alreadyEdited) return false;

    final createdAt = extractExactCreatedAt(msg);
    if (createdAt == null) return false;
    return DateTime.now().difference(createdAt) <= messageEditWindow;
  }

  static DateTime getMessageDateTime(
    Map<String, dynamic> msg, [
    List<Map<String, dynamic>>? fallbackList,
    DateTime? fallback,
  ]) {
    if (msg['dateTime'] is DateTime) {
      final dt = msg['dateTime'] as DateTime;
      if (dt.year > 1970) return dt.toLocal();
    }
    final fromCreated = _parseServerDateTime(msg['created_at']);
    if (fromCreated != null) return fromCreated;
    final fromTime = _parseServerDateTime(msg['time']);
    if (fromTime != null) return fromTime;
    if (fallbackList != null) {
      for (final m in fallbackList) {
        final pm = _parseServerDateTime(m['created_at']) ??
            _parseServerDateTime(m['time']);
        if (pm != null) return pm;
      }
    }
    return fallback ?? DateTime.now();
  }

  static String getDatePillLabel(DateTime dt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final msgDay = DateTime(dt.year, dt.month, dt.day);
    final diff = today.difference(msgDay).inDays;

    if (diff == 0) return 'اليوم';
    if (diff == 1) return 'الأمس';
    if (diff == 2) return 'أول أمس';

    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  }

  static bool isConversationStartedMessage(Map<String, dynamic> msg) {
    final autoType = msg['auto_type']?.toString();
    final metaAutoType =
        msg['metadata'] is Map ? msg['metadata']['auto_type']?.toString() : null;
    return autoType == 'chat_started' || metaAutoType == 'chat_started';
  }

  static bool isWelcomeCardMessage(Map<String, dynamic> msg) {
    final type = msg['type']?.toString();
    final autoType = msg['auto_type']?.toString();
    final metaAutoType =
        msg['metadata'] is Map ? msg['metadata']['auto_type']?.toString() : null;
    return type == 'welcome_card' ||
        autoType == 'admin_welcome_card' ||
        metaAutoType == 'admin_welcome_card';
  }

  static void sortMessagesChronologically(List<Map<String, dynamic>> list) {
    final DateTime fallbackDt = DateTime.now();
    list.sort((a, b) {
      final int idA = (a['id'] is int)
          ? a['id'] as int
          : (int.tryParse(a['id']?.toString() ?? '') ?? 0);
      final int idB = (b['id'] is int)
          ? b['id'] as int
          : (int.tryParse(b['id']?.toString() ?? '') ?? 0);

      final bool isStartA = isConversationStartedMessage(a);
      final bool isStartB = isConversationStartedMessage(b);
      if (isStartA && !isStartB) return -1;
      if (isStartB && !isStartA) return 1;

      final bool isWelcomeA = isWelcomeCardMessage(a);
      final bool isWelcomeB = isWelcomeCardMessage(b);
      if (isWelcomeA && !isWelcomeB) return -1;
      if (isWelcomeB && !isWelcomeA) return 1;

      final dtA = getMessageDateTime(a, null, fallbackDt);
      final dtB = getMessageDateTime(b, null, fallbackDt);
      final int dtCompare = dtA.compareTo(dtB);
      if (dtCompare != 0) return dtCompare;

      if (idA > 0 && idB > 0) {
        return idA.compareTo(idB);
      }

      if (idA > 0 && idB <= 0) return -1;
      if (idB > 0 && idA <= 0) return 1;

      return 0;
    });
  }

  static bool shouldShowDatePill(
    List<Map<String, dynamic>> msgs,
    int index, {
    bool hasMoreOlder = false,
  }) {
    if (msgs.isEmpty || index < 0 || index >= msgs.length) return false;

    if (hasMoreOlder) {
      if (isConversationStartedMessage(msgs[index]) ||
          isWelcomeCardMessage(msgs[index])) {
        return false;
      }
      int prevIdx = index - 1;
      while (prevIdx >= 0 &&
          (isConversationStartedMessage(msgs[prevIdx]) ||
              isWelcomeCardMessage(msgs[prevIdx]))) {
        prevIdx--;
      }
      if (prevIdx < 0) {
        return true;
      }
      final cur = getMessageDateTime(msgs[index], msgs);
      final prev = getMessageDateTime(msgs[prevIdx], msgs);
      return cur.year != prev.year ||
          cur.month != prev.month ||
          cur.day != prev.day;
    }

    if (index == 0) return true;
    final cur = getMessageDateTime(msgs[index], msgs);
    final prev = getMessageDateTime(msgs[index - 1], msgs);
    return cur.year != prev.year ||
        cur.month != prev.month ||
        cur.day != prev.day;
  }

  static String formatRatingCompactTime(dynamic rawTime, {dynamic ratedAt}) {
    DateTime? dt;
    for (final candidate in [ratedAt, rawTime]) {
      if (candidate == null) continue;
      if (candidate is DateTime) {
        dt = candidate;
        break;
      }
      final s = candidate.toString().trim();
      if (s.isEmpty) continue;
      if (s == 'الآن' ||
          s.endsWith('ث') ||
          s.endsWith('د') ||
          s.endsWith('س') ||
          s.endsWith('ي') ||
          s.endsWith('ش') ||
          s.endsWith('سنة')) {
        return s;
      }
      final iso = s.contains('T') ? s : s.replaceAll(' ', 'T');
      final withZ = (iso.endsWith('Z') || iso.contains('+')) ? iso : '${iso}Z';
      final parsed = DateTime.tryParse(withZ) ?? DateTime.tryParse(iso);
      if (parsed != null && (s.contains('-') || s.contains('/'))) {
        dt = parsed.toLocal();
        break;
      }
    }

    if (dt == null) {
      final rawStr = rawTime?.toString().trim();
      if (rawStr != null && rawStr.isNotEmpty && !rawStr.contains(':')) {
        return rawStr;
      }
      return 'الآن';
    }

    final now = DateTime.now();
    final diff = now.difference(dt);

    if (diff.isNegative || diff.inSeconds < 15) {
      return 'الآن';
    } else if (diff.inSeconds < 60) {
      return '${diff.inSeconds}ث';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}د';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}س';
    } else if (diff.inDays < 30) {
      return '${diff.inDays}ي';
    } else if (diff.inDays < 365) {
      final months = (diff.inDays / 30).floor();
      return '${months > 0 ? months : 1}ش';
    } else {
      final years = (diff.inDays / 365).floor();
      return '${years > 0 ? years : 1}سنة';
    }
  }

  static String formatMessageTime(dynamic raw) {
    if (raw == null) return 'الآن';
    DateTime? dt;
    if (raw is DateTime) {
      dt = raw.toLocal();
    } else {
      final s = raw.toString().trim();
      if (s.isEmpty) return 'الآن';
      if (s.contains(':') && !s.contains('-') && !s.contains('/')) {
        return s;
      }
      dt = _parseServerDateTime(s);
    }
    if (dt == null) return 'الآن';
    final h = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final m = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'م' : 'ص';
    return '$h:$m $period';
  }
}
