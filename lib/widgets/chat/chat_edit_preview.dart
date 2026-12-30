import 'package:flutter/material.dart';
import 'chat_theme.dart';

/// شريط معاينة تعديل الرسالة أعلى حقل الكتابة السفلي
class ChatEditPreview extends StatelessWidget {
  final String originalText;
  final VoidCallback onClose;

  const ChatEditPreview({
    super.key,
    required this.originalText,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color accentColor =
        isDark ? WPChatColors.darkGoldenPrimary : WPChatColors.brandTeal;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 14, 6),
      decoration: BoxDecoration(
        color: isDark
            ? WPChatColors.darkElevatedSurface
            : const Color(0xFFF6F9FB),
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? WPChatColors.darkBorder
                : Colors.black.withValues(alpha: 0.06),
            width: 0.8,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 3.5,
            height: 34,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.edit_rounded,
            size: 18,
            color: accentColor,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'تعديل الرسالة',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  originalText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark
                        ? WPChatColors.darkTextSecondary
                        : const Color(0xFF54656F),
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: onClose,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.1)
                    : Colors.black.withValues(alpha: 0.06),
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.close_rounded,
                size: 16,
                color: isDark ? Colors.white70 : const Color(0xFF54656F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
