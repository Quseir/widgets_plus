import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../chat_date_helpers.dart';
import '../chat_host_config.dart';
import '../chat_theme.dart';

/// كارت الترحيب الفاخر الرسمي الصادر من إدارة طمأنينة للمستخدمين الجدد (Chat Welcome Card)
class ChatWelcomeCard extends StatelessWidget {
  final Map<String, dynamic> message;
  final bool isReadOnly;
  final VoidCallback? onActionTap;

  const ChatWelcomeCard({
    super.key,
    required this.message,
    this.isReadOnly = false,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    bool isTruthy(dynamic v) =>
        v == true || v == 1 || v == '1' || v == 'true';
    final meta = message['metadata'] is Map ? message['metadata'] as Map : null;
    final bool isAnon = isTruthy(message['is_anonymous']) ||
        isTruthy(message['isAnonymous']) ||
        isTruthy(meta?['is_anonymous']) ||
        isTruthy(meta?['isAnonymous']);
    final String rawClientName =
        (message['clientName'] ??
                message['userName'] ??
                message['client_name'] ??
                '')
            .toString()
            .trim();
    final String clientName =
        (isAnon || rawClientName.isEmpty || rawClientName == 'null')
            ? 'بك'
            : rawClientName;

    final String timeLabel = ChatDateHelpers.formatMessageTime(
      message['time'] ?? message['created_at'] ?? message['dateTime'],
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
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
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(context, isDark, timeLabel),
              const SizedBox(height: 14),
              _buildGreetingContent(context, isDark, clientName),
              const SizedBox(height: 16),
              _buildPillFeatures(context, isDark),
              const SizedBox(height: 16),
              _buildActionButton(context, isDark),
              const SizedBox(height: 12),
              _buildSecurityFooter(context, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark, String timeLabel) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark ? const Color(0xFF222326) : const Color(0xFFFFFDF8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.06),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          foregroundDecoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.14)
                  : const Color(0xFFE2D8C5),
              width: 1.5,
            ),
          ),
          padding: const EdgeInsets.all(2.5),
          child: ClipOval(
            child: WPChatHostConfig.instance.adminAvatar.startsWith('http')
                ? CachedNetworkImage(
                    imageUrl: WPChatHostConfig.instance.adminAvatar,
                    fit: BoxFit.cover,
                    fadeInDuration: Duration.zero,
                    fadeOutDuration: Duration.zero,
                    placeholderFadeInDuration: Duration.zero,
                    errorWidget: (_, __, ___) => const Icon(
                      Icons.admin_panel_settings_rounded,
                      color: Color(0xFFD4AF37),
                      size: 24,
                    ),
                  )
                : Image.asset(
                    WPChatHostConfig.instance.adminAvatar,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.admin_panel_settings_rounded,
                      color: Color(0xFFD4AF37),
                      size: 24,
                    ),
                  ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'إدارة طمأنينة',
                    style: TextStyle(
                      color: isDark ? Colors.white : WPChatColors.brandDeepTeal,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'DINNextLTArabicRegular',
                    ),
                  ),
                  const SizedBox(width: 5),
                  Icon(
                    Icons.verified_rounded,
                    color: isDark
                        ? WPChatColors.darkChampagneBright
                        : const Color(0xFFD4AF37),
                    size: 17,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF3B92AC).withValues(alpha: 0.18)
                      : const Color(0xFFB3924B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'رسالة ترحيبية رسمية',
                  style: TextStyle(
                    color: isDark
                        ? const Color(0xFF67C6E3)
                        : const Color(0xFF8A6D2B),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'DINNextLTArabicRegular',
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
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
        ),
      ],
    );
  }

  Widget _buildGreetingContent(
    BuildContext context,
    bool isDark,
    String clientName,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: 'مرحباً ',
            style: TextStyle(
              color: isDark ? Colors.white : WPChatColors.brandDeepTeal,
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              fontFamily: 'DINNextLTArabicRegular',
              height: 1.4,
            ),
            children: [
              TextSpan(
                text: clientName,
                style: TextStyle(
                  color: isDark
                      ? WPChatColors.darkChampagneBright
                      : const Color(0xFF8A6D2B),
                  fontWeight: FontWeight.w900,
                ),
              ),
              const TextSpan(text: ' في مساحتك الآمنة 🤍'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'يسعدنا ويشرفنا انضمامك إلى منظومة طمأنينة. صُممت هذه المنصة لتكون ملاذك الآمن والمطمئن للاستشارات المتخصصة؛ خصوصيتك التامة هي أولويتنا المطلقة، وفريقنا الإداري متواجد دائماً لخدمتك ومرافقتك في كل خطوة.',
          style: TextStyle(
            color: isDark
                ? WPChatColors.darkTextPrimary.withValues(alpha: 0.88)
                : const Color(0xFF4A5568),
            fontSize: 13,
            fontWeight: FontWeight.w500,
            fontFamily: 'DINNextLTArabicRegular',
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildPillFeatures(BuildContext context, bool isDark) {
    return Row(
      children: [
        Expanded(
          child: _buildFeaturePill(
            icon: Icons.shield_rounded,
            title: 'سرية مطلقة',
            isDark: isDark,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildFeaturePill(
            icon: Icons.workspace_premium_rounded,
            title: 'خبراء موثقون',
            isDark: isDark,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildFeaturePill(
            icon: Icons.support_agent_rounded,
            title: 'دعم ومتابعة',
            isDark: isDark,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturePill({
    required IconData icon,
    required String title,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: isDark
            ? WPChatColors.darkElevatedSurface
            : Colors.white.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : const Color(0xFFD4AF37).withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 18,
            color: isDark ? const Color(0xFF3B92AC) : const Color(0xFFB3924B),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isDark
                  ? WPChatColors.darkTextPrimary
                  : const Color(0xFF334155),
              fontFamily: 'DINNextLTArabicRegular',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, bool isDark) {
    return InkWell(
      onTap: onActionTap ??
          () => WPChatHostConfig.instance.openExploreExperts?.call(context),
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
              Icons.explore_rounded,
              color: Colors.white,
              size: 18,
            ),
            SizedBox(width: 8),
            Text(
              'استكشف الخبراء والمختصين',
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
          Icons.lock_rounded,
          size: 13,
          color: isDark ? Colors.white38 : const Color(0xFF94A3B8),
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            'محادثة مباشرة ومحمية مع إدارة المنظومة',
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
