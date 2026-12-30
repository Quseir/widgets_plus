import 'package:flutter/material.dart';

/// لوحة الألوان الموحدة لمكونات المحادثة المشتركة بين `tamanina` و`tamanina_admin`.
/// أي تعديل في هذه الألوان ينعكس فورياً على التطبيقين معاً.
class WPChatColors {
  WPChatColors._();

  // لوحة الوضع الليلي الفحمي الذهبي (Maghrib Night)
  static const Color maghribSkyTop = Color(0xFF141415);
  static const Color maghribSkyMid = Color(0xFF252527);
  static const Color charcoalBottom = Color(0xFF333335);

  static const Color darkCardSurface = Color(0xFF1D1D1E);
  static const Color darkElevatedSurface = Color(0xFF252527);
  static const Color darkBorder = Color(0xFF2C2B29);

  static const Color darkTextPrimary = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFFA6A6AA);

  static const Color darkGoldenPrimary = Color(0xFFCEB88F);
  static const Color darkChampagneBright = Color(0xFFE0CCA4);
  static const Color darkChampagneMuted = Color(0xFFC6B38E);

  // ألوان العلامة والحالات في الوضع النهاري
  static const Color brandTeal = Color(0xFF3C8CA3);
  static const Color brandTealDark = Color(0xFF2C6D7E);
  static const Color brandDeepTeal = Color(0xFF1E5B75);
  static const Color darkButtonTextOnGold = Color(0xFF1A1814);

  // خلفيات الفقاعات والردود
  static const Color sentBubbleLight = Color(0xFFD6E4EB);
  static const Color sentBubbleDarkTop = Color(0xFF255366);
  static const Color sentBubbleDarkBottom = Color(0xFF1E2226);
  static const Color sentBubbleDarkSolid = Color(0xFF244C5C);
  static const Color receivedBubbleDark = Color(0xFF1C1D1F);

  // خلفيات كروت النظام والإشعارات
  static const List<Color> noticeCardGradientDark = [
    Color(0xFF232426),
    Color(0xFF1C1D1F),
    Color(0xFF17181A),
  ];

  static const List<Color> noticeCardGradientLight = [
    Color(0xFFFFFDF8),
    Color(0xFFF9F5EC),
    Color(0xFFF3ECE0),
  ];
}
