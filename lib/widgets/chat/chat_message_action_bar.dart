import 'package:flutter/material.dart';
import 'chat_theme.dart';

/// شريط الإجراءات السفلي للرسالة المحددة بالضغط المطول (بنفس مقاس وتصميم حقل كتابة الرسائل)
class ChatMessageActionBar extends StatelessWidget {
  final bool isMe;
  final bool isVoice;
  final bool isEdited;
  final bool isDeleted;
  final bool isReadOnly;
  final DateTime? createdAt;
  final VoidCallback onClose;
  final VoidCallback onDetails;
  final VoidCallback? onReply;
  final VoidCallback? onCopy;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onRate;
  final VoidCallback? onReport;

  const ChatMessageActionBar({
    super.key,
    required this.isMe,
    this.isVoice = false,
    this.isEdited = false,
    this.isDeleted = false,
    this.isReadOnly = false,
    this.createdAt,
    required this.onClose,
    required this.onDetails,
    this.onReply,
    this.onCopy,
    this.onEdit,
    this.onDelete,
    this.onRate,
    this.onReport,
  });

  bool get _canShowEdit {
    if (!isMe ||
        isReadOnly ||
        isVoice ||
        isEdited ||
        isDeleted ||
        onEdit == null) {
      return false;
    }
    if (createdAt == null) return false;
    return DateTime.now().difference(createdAt!) <= const Duration(minutes: 7);
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color unifiedIconColor =
        isDark ? WPChatColors.darkGoldenPrimary : WPChatColors.brandTeal;
    final actions = <_ActionItemData>[
      _ActionItemData(
        icon: Icons.info_outline_rounded,
        label: 'التفاصيل',
        color: unifiedIconColor,
        onTap: () {
          onClose();
          onDetails();
        },
      ),
      if (!isDeleted && !isReadOnly && onReply != null)
        _ActionItemData(
          icon: Icons.reply_rounded,
          label: 'رد',
          color: unifiedIconColor,
          onTap: () {
            onClose();
            onReply!();
          },
        ),
      if (!isVoice && onCopy != null)
        _ActionItemData(
          icon: Icons.copy_rounded,
          label: 'نسخ',
          color: unifiedIconColor,
          onTap: () {
            onClose();
            onCopy!();
          },
        ),
      if (_canShowEdit)
        _ActionItemData(
          icon: Icons.edit_outlined,
          label: 'تعديل',
          color: unifiedIconColor,
          onTap: () {
            onClose();
            onEdit!();
          },
        ),
      if (!isDeleted && isMe && !isReadOnly && onDelete != null)
        _ActionItemData(
          icon: Icons.delete_outline_rounded,
          label: 'حذف',
          color: unifiedIconColor,
          onTap: () {
            onClose();
            onDelete!();
          },
        ),
      if (!isMe && !isReadOnly && onRate != null)
        _ActionItemData(
          icon: Icons.star_outline_rounded,
          label: 'تقييم المستخدم',
          color: unifiedIconColor,
          onTap: () {
            final rateCb = onRate!;
            onClose();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              rateCb();
            });
          },
        ),
      if (!isMe && onReport != null)
        _ActionItemData(
          icon: Icons.report_gmailerrorred_rounded,
          label: 'إبلاغ',
          color: unifiedIconColor,
          onTap: () {
            final reportCb = onReport!;
            onClose();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              reportCb();
            });
          },
        ),
    ];

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOutCubic,
      builder: (context, anim, child) => Opacity(
        opacity: anim,
        child: Transform.translate(
          offset: Offset(0, (1.0 - anim) * 8),
          child: child,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark ? WPChatColors.darkCardSurface : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: isDark
                      ? Border.all(color: WPChatColors.darkBorder)
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.05),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final bool needsScroll =
                        actions.length * 46.0 > constraints.maxWidth;
                    if (needsScroll) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: actions
                              .map(
                                (item) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  child: _ActionButton(item: item),
                                ),
                              )
                              .toList(),
                        ),
                      );
                    }
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children:
                          actions.map((item) => _ActionButton(item: item)).toList(),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onClose,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isDark
                      ? WPChatColors.darkGoldenPrimary
                      : WPChatColors.brandTeal,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.close_rounded,
                    color: isDark
                        ? WPChatColors.darkButtonTextOnGold
                        : Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionItemData {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionItemData({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}

class _ActionButton extends StatelessWidget {
  final _ActionItemData item;

  const _ActionButton({required this.item});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: item.label,
      button: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: item.onTap,
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            width: 42,
            height: 40,
            child: Center(
              child: Icon(item.icon, size: 22, color: item.color),
            ),
          ),
        ),
      ),
    );
  }
}
