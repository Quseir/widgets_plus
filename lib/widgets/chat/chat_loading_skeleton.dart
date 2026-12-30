import 'package:flutter/material.dart';
import 'chat_bubble.dart';
import 'chat_theme.dart';

/// مؤشر تحميل هيكلي (Skeleton) لفقاعات المحادثة أثناء الجلب الأولي للرسائل
/// يمنع وميض ظهور الشاشة الفارغة ثم القفز عند وصول الرسائل في القوائم المعكوسة (reverse: true).
class ChatMessagesLoadingSkeleton extends StatefulWidget {
  const ChatMessagesLoadingSkeleton({super.key});

  @override
  State<ChatMessagesLoadingSkeleton> createState() =>
      _ChatMessagesLoadingSkeletonState();
}

class _ChatMessagesLoadingSkeletonState
    extends State<ChatMessagesLoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static const _items = [
    (isMe: true, isFirst: true, isLast: false, widthFactor: 0.56, lines: 2),
    (isMe: true, isFirst: false, isLast: true, widthFactor: 0.42, lines: 1),
    (isMe: false, isFirst: true, isLast: false, widthFactor: 0.64, lines: 2),
    (isMe: false, isFirst: false, isLast: true, widthFactor: 0.48, lines: 1),
    (isMe: true, isFirst: true, isLast: true, widthFactor: 0.60, lines: 2),
    (isMe: false, isFirst: true, isLast: true, widthFactor: 0.52, lines: 2),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.sizeOf(context).width;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final double t = Curves.easeInOut.transform(_controller.value);
        final Color boneColor = isDark
            ? Color.lerp(
                const Color(0xFF2E2E2E),
                const Color(0xFF3A3A3A),
                t,
              )!
            : Color.lerp(
                const Color(0xFFE7ECF0),
                const Color(0xFFF3F6F8),
                t,
              )!;

        return ListView.builder(
          reverse: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(12, 20, 12, 25),
          itemCount: _items.length,
          itemBuilder: (context, idx) {
            final item = _items[idx];
            final Color bubbleColor = isDark
                ? WPChatColors.receivedBubbleDark
                : (item.isMe ? WPChatColors.sentBubbleLight : Colors.white);

            final Widget avatarColumn = item.isFirst
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: boneColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        width: 28,
                        height: 8,
                        decoration: BoxDecoration(
                          color: boneColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  )
                : const SizedBox(width: 48);

            final Widget bubble = CustomPaint(
              painter: WhatsAppBubblePainter(
                isMe: item.isMe,
                isFirstInGroup: item.isFirst,
                isLastInGroup: item.isLast,
                color: bubbleColor,
                showShadow: !isDark,
              ),
              child: Container(
                width: screenWidth * item.widthFactor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (item.isFirst) ...[
                      Container(
                        width: 78,
                        height: 11,
                        decoration: BoxDecoration(
                          color: boneColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    Container(
                      width: double.infinity,
                      height: 12,
                      decoration: BoxDecoration(
                        color: boneColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    if (item.lines == 2) ...[
                      const SizedBox(height: 7),
                      FractionallySizedBox(
                        widthFactor: 0.72,
                        child: Container(
                          height: 12,
                          decoration: BoxDecoration(
                            color: boneColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );

            return Padding(
              padding: EdgeInsetsDirectional.only(
                top: item.isFirst ? 10 : 2,
                start: item.isMe ? 40 : 0,
                end: item.isMe ? 0 : 40,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: item.isMe
                    ? MainAxisAlignment.end
                    : MainAxisAlignment.start,
                children: [
                  if (!item.isMe) ...[
                    avatarColumn,
                    const SizedBox(width: 6),
                  ],
                  Flexible(child: bubble),
                  if (item.isMe) ...[
                    const SizedBox(width: 6),
                    avatarColumn,
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}
