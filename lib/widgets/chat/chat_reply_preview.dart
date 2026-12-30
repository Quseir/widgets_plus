import 'package:flutter/material.dart';
import 'chat_reply_quote.dart';
import 'chat_theme.dart';

/// ودجت معاينة الرسالة المقتبسة للرد فوق شريط الإدخال
class ChatReplyPreview extends StatelessWidget {
  final Map<String, dynamic>? replyMessage;
  final VoidCallback onClose;

  const ChatReplyPreview({
    super.key,
    required this.replyMessage,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    if (replyMessage == null) return const SizedBox.shrink();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? WPChatColors.darkCardSurface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: ChatReplyQuote(
        repliedTo: replyMessage!,
        isPreview: true,
        onClose: onClose,
      ),
    );
  }
}
