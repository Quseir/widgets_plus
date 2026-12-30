import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../themes/colors.themes.dart' show WPColors;
import '../chat_date_helpers.dart';
import '../chat_host_config.dart';
import '../chat_theme.dart';

/// كارت إشعار طلب سحب الأموال داخل محادثة إدارة طمأنينة الموحد (ChatWithdrawalCard)
class ChatWithdrawalCard extends StatelessWidget {
  final Map<String, dynamic> message;
  final bool isReadOnly;
  final VoidCallback? onTap;

  const ChatWithdrawalCard({
    super.key,
    required this.message,
    this.isReadOnly = false,
    this.onTap,
  });

  static bool isWithdrawalMessage(Map<String, dynamic> msg) {
    final meta = msg['metadata'] is Map ? msg['metadata'] as Map : null;
    final String autoType =
        (msg['auto_type'] ?? meta?['auto_type'] ?? meta?['action_type'] ?? '')
            .toString();
    if (autoType == 'process_withdrawal' ||
        autoType == 'transfer_withdrawal' ||
        autoType == 'reject_withdrawal') {
      return true;
    }
    final String rawText =
        (msg['text'] ?? msg['content'] ?? meta?['content'] ?? '').toString();
    return rawText.contains('استلمت طلب سحب الأموال الخاص بك') ||
        rawText.contains('إجراءات التحويل البنكي لطلب سحب الأموال') ||
        rawText.contains('تعذر إتمام طلب سحب الأموال رقم');
  }

  String _formatAmount(double value) {
    if (value == 0) return '0';
    String result = value.toStringAsFixed(2);
    if (result.contains('.')) {
      while (result.endsWith('0')) {
        result = result.substring(0, result.length - 1);
      }
      if (result.endsWith('.')) {
        result = result.substring(0, result.length - 1);
      }
    }
    return result;
  }

  String _formatIban(String rawIban) {
    final clean = rawIban.replaceAll(' ', '').trim();
    if (clean.length <= 8) return clean;
    final prefix = clean.substring(0, 4);
    final suffix = clean.substring(clean.length - 4);
    return '$prefix••••$suffix';
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bool isLabanita =
        Theme.of(context).colorScheme.primary == WPColors.labanitaPrimary;
    final bool effectiveLabanita = isLabanita || !isDarkMode;
    final host = WPChatHostConfig.instance;

    final meta = message['metadata'] is Map
        ? Map<String, dynamic>.from(message['metadata'] as Map)
        : <String, dynamic>{};

    final String rawContent =
        (message['text'] ?? message['content'] ?? meta['content'] ?? '')
            .toString()
            .trim();

    final String autoType =
        (message['auto_type'] ?? meta['auto_type'] ?? meta['action_type'] ?? '')
            .toString();

    String status = (meta['status'] ?? '').toString().toLowerCase();
    if (status.isEmpty) {
      if (autoType == 'transfer_withdrawal' ||
          rawContent.contains('تم إتمام إجراءات التحويل البنكي')) {
        status = 'transferred';
      } else if (autoType == 'reject_withdrawal' ||
          rawContent.contains('تعذر إتمام طلب سحب الأموال')) {
        status = 'rejected';
      } else {
        status = 'pending';
      }
    }

    String requestNo =
        (meta['request_no'] ?? message['request_no'] ?? '').toString().trim();
    if (requestNo.isEmpty && rawContent.isNotEmpty) {
      final match =
          RegExp(r'#?(WR-\d+)', caseSensitive: false).firstMatch(rawContent);
      if (match != null && match.group(1) != null) {
        requestNo = match.group(1)!.toUpperCase();
      }
    }
    requestNo = requestNo.replaceAll('#', '').trim();

    double amount = double.tryParse(
          (meta['amount'] ?? message['amount'] ?? '')
              .toString()
              .replaceAll(',', ''),
        ) ??
        0.0;
    if (amount <= 0 && rawContent.isNotEmpty) {
      final match = RegExp(
        r'بقيمة\s*\(?([\d,]+(?:\.\d+)?)\s*ر\.س',
      ).firstMatch(rawContent);
      if (match != null && match.group(1) != null) {
        amount = double.tryParse(match.group(1)!.replaceAll(',', '')) ?? 0.0;
      }
    }

    String bankName = (meta['bank_name'] ?? '').toString().trim();
    if (bankName.isEmpty && rawContent.isNotEmpty) {
      final match = RegExp(r'إلى\s*\(([^\)]+)\)').firstMatch(rawContent);
      if (match != null && match.group(1) != null) {
        bankName = match.group(1)!.trim();
      }
    }
    if (bankName.isEmpty) {
      bankName = 'تحويل بنكي';
    }

    final String iban = (meta['iban'] ?? '').toString().trim();
    final String accountName = (meta['account_name'] ?? '').toString().trim();
    String reason = (meta['reason'] ?? '').toString().trim();
    if (reason.isEmpty && status == 'rejected' && rawContent.isNotEmpty) {
      final match =
          RegExp(r'بسبب:\s*\(?([^\.\)]+)\)?').firstMatch(rawContent);
      if (match != null && match.group(1) != null) {
        reason = match.group(1)!.trim();
      }
    }

    final String timeLabel = ChatDateHelpers.formatMessageTime(
      message['time'] ?? message['created_at'] ?? message['dateTime'],
    );

    final Color accentColor;
    final Color softAccent;
    final IconData headerIcon;
    final IconData statusIcon;
    final String statusLabel;
    final Color infoTextColor;

    if (status == 'transferred') {
      accentColor = const Color(0xFF2E7D32);
      softAccent = const Color(0xFF4CAF50);
      headerIcon = Icons.check_circle_rounded;
      statusIcon = Icons.task_alt_rounded;
      statusLabel = 'تم التحويل';
      infoTextColor = isDarkMode ? Colors.white70 : const Color(0xFF1B5E20);
    } else if (status == 'rejected') {
      accentColor = const Color(0xFFC62828);
      softAccent = const Color(0xFFE53935);
      headerIcon = Icons.warning_amber_rounded;
      statusIcon = Icons.replay_rounded;
      statusLabel = 'مرفوض ومسترد';
      infoTextColor = isDarkMode ? Colors.white70 : const Color(0xFF7F1D1D);
    } else {
      accentColor = const Color(0xFFD9822B);
      softAccent = const Color(0xFFE5A93B);
      headerIcon = Icons.hourglass_top_rounded;
      statusIcon = Icons.schedule_rounded;
      statusLabel = 'قيد المراجعة';
      infoTextColor = isDarkMode ? Colors.white70 : const Color(0xFF5F4300);
    }

    final String displayBody = status == 'transferred'
        ? 'نسعد بإبلاغك بأنه قد تم إتمام إجراءات التحويل البنكي لطلب سحب الأموال الخاص بك بنجاح، شاكرين ثقتك الدائمة بمنصة طمأنينة.'
        : (status == 'rejected'
            ? 'تعذر إتمام طلب سحب الأموال${reason.isNotEmpty ? " بسبب: ($reason)" : ""}، وقد تمت إعادة المبلغ بالكامل إلى رصيد محفظتك الرئيسية في التطبيق.'
            : 'أهلاً بك شريكنا العزيز في طمأنينة، تم استلام طلب سحب الأموال الخاص بك وهو الآن قيد المراجعة والتدقيق المالي، وسيتم إشعارك فور إتمام الإجراءات.');

    final Color currencyColor =
        isDarkMode ? Colors.grey[400]! : Colors.grey[600]!;

    return GestureDetector(
      onTap: isReadOnly
          ? null
          : (onTap ?? () => host.openMoneyTransfers?.call(context)),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: effectiveLabanita
              ? WPColors.labanitaCardBackground
              : (isDarkMode ? WPChatColors.darkCardSurface : Colors.white),
          borderRadius: BorderRadius.circular(24),
          border: isDarkMode
              ? null
              : Border.all(
                  color: const Color(0xFFB3924B).withValues(alpha: 0.25),
                  width: 1.2,
                ),
          boxShadow: isDarkMode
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: softAccent.withValues(alpha: 0.14),
                      ),
                      padding: const EdgeInsets.all(3),
                      child: host.adminAvatar.startsWith('http')
                          ? ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: host.adminAvatar,
                                fit: BoxFit.cover,
                                fadeInDuration: Duration.zero,
                                fadeOutDuration: Duration.zero,
                                placeholderFadeInDuration: Duration.zero,
                                errorWidget: (_, __, ___) => Icon(
                                  Icons.shield_rounded,
                                  size: 14,
                                  color: accentColor,
                                ),
                              ),
                            )
                          : Image.asset(
                              host.adminAvatar,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Icon(
                                Icons.shield_rounded,
                                size: 14,
                                color: accentColor,
                              ),
                            ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'إدارة طمأنينة',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode
                            ? Colors.white70
                            : WPChatColors.brandDeepTeal,
                        fontFamily: 'DINNextLTArabicRegular',
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.verified_rounded,
                      color: Color(0xFFD4AF37),
                      size: 14,
                    ),
                  ],
                ),
                Text(
                  timeLabel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: softAccent.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: softAccent.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Icon(headerIcon, color: accentColor, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              'طلب سحب أموال',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.bold,
                                color: effectiveLabanita
                                    ? WPColors.labanitaText
                                    : (isDarkMode
                                        ? Colors.white
                                        : Colors.black87),
                                fontFamily: 'DINNextLTArabicRegular',
                              ),
                            ),
                          ),
                          if (requestNo.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: isDarkMode
                                    ? Colors.white.withValues(alpha: 0.08)
                                    : Colors.black.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '#$requestNo',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'monospace',
                                  color: isDarkMode
                                      ? Colors.grey[300]
                                      : Colors.grey[700],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        iban.isNotEmpty
                            ? '$bankName • ${_formatIban(iban)}'
                            : bankName,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isDarkMode
                              ? Colors.grey[400]
                              : Colors.grey[600],
                          fontFamily: 'DINNextLTArabicRegular',
                        ),
                      ),
                      if (accountName.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          'باسم: $accountName',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: isDarkMode
                                ? Colors.grey[500]
                                : Colors.grey[600],
                            fontFamily: 'DINNextLTArabicRegular',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (amount > 0)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatAmount(amount),
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: accentColor,
                            ),
                          ),
                          const SizedBox(width: 4),
                          host.currencySymbolBuilder != null
                              ? host.currencySymbolBuilder!(
                                  context,
                                  currencyColor,
                                  15,
                                )
                              : Text(
                                  'ريال',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: currencyColor,
                                    fontFamily: 'DINNextLTArabicRegular',
                                  ),
                                ),
                        ],
                      ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: softAccent.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: softAccent.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(statusIcon, size: 12, color: accentColor),
                          const SizedBox(width: 4),
                          Text(
                            statusLabel,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: accentColor,
                              fontFamily: 'DINNextLTArabicRegular',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: softAccent.withValues(alpha: isDarkMode ? 0.08 : 0.10),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                displayBody,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  height: 1.6,
                  color: infoTextColor,
                  fontFamily: 'DINNextLTArabicRegular',
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_rounded,
                  size: 13,
                  color: isDarkMode ? Colors.white38 : const Color(0xFF94A3B8),
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    'إشعار رسمي صادر ومعتمد من إدارة منظومة طمأنينة 🤍',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color:
                          isDarkMode ? Colors.white38 : const Color(0xFF94A3B8),
                      fontFamily: 'DINNextLTArabicRegular',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
