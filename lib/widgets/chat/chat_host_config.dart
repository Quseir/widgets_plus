import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// واجهة جلسة التسجيل الصوتي المحقونة من التطبيق المضيف داخل [ChatInputField]
/// دون ربط باكدج `widgets_plus` بمكتبات التسجيل الصوتية الخاصة بالمنصات.
abstract class WPChatVoiceRecorderHandle {
  ValueListenable<bool>? get micUnavailableListenable => null;

  Future<void> checkMicAvailability() async {}

  Future<bool> startRecording();

  Future<void> cancelRecording();

  Widget buildRecordingBar({
    required VoidCallback onCancel,
    required void Function(Map<String, dynamic> recordData) onSend,
  });

  void dispose();
}

/// مهيّئ التكامل المشترك بين باكدج `widgets_plus` والتطبيقات المستضيفة (`tamanina` و`tamanina_admin`).
/// يتيح لمكونات المحادثة الموحدة استخدام حلول الأفاتار والتنقل والتسجيل الصوتي الخاصة بكل تطبيق دون ازدواجية في الأكواد.
class WPChatHostConfig {
  WPChatHostConfig._();

  static final WPChatHostConfig instance = WPChatHostConfig._();

  String adminAvatar = 'assets/images/administrator-logo-color-monochrome.png';
  String platformAvatar = 'assets/images/tamanina-logo-color-2.png';
  String defaultMaleAvatar = 'assets/images/avatar/avatar-man-blue.jpg';
  String defaultFemaleAvatar = 'assets/images/avatar/avatar-girl-blue.jpg';
  String anonymousAvatar = 'assets/images/avatar/avatar-man-default.jpg';
  String anonymousFemaleAvatar = 'assets/images/avatar/avatar-girl-default.jpg';

  String Function(
    String? input, {
    String? gender,
    int? id,
    String? name,
  })? avatarResolver;

  String Function(
    String? avatar, {
    String? name,
    List<Map<String, String>>? contacts,
  })? expertAvatarResolver;

  String Function(String? gender, {int? id, String? name})?
      defaultAvatarByGenderResolver;

  String? Function()? currentUserGenderGetter;
  String? Function()? currentClientAvatarGetter;
  String? Function()? activeExpertAvatarGetter;
  String Function(String fullName)? participantShortNameFormatter;

  void Function(BuildContext context)? openExploreExperts;
  void Function(BuildContext context)? openMoneyTransfers;

  void Function(
    BuildContext context, {
    dynamic expertId,
    required String expertName,
    String? avatarUrl,
    List<Map<String, String>> contacts,
  })? openExpertProfile;

  void Function(
    BuildContext context, {
    int? clientId,
    required String clientName,
    String? avatarUrl,
  })? openClientProfile;

  Widget Function(BuildContext context, Color color, double size)?
      currencySymbolBuilder;

  WPChatVoiceRecorderHandle Function()? voiceRecorderFactory;

  String resolveAvatar(
    String? input, {
    String? gender,
    int? id,
    String? name,
  }) {
    if (avatarResolver != null) {
      return avatarResolver!(input, gender: gender, id: id, name: name);
    }
    final clean = (input ?? '').trim();
    if (clean.isEmpty) {
      return getDefaultAvatarByGender(gender, id: id, name: name);
    }
    return clean;
  }

  String resolveExpertAvatar(
    String? avatar, {
    String? name,
    List<Map<String, String>>? contacts,
  }) {
    if (expertAvatarResolver != null) {
      return expertAvatarResolver!(avatar, name: name, contacts: contacts);
    }
    final clean = (avatar ?? '').trim();
    return clean.isNotEmpty ? clean : defaultMaleAvatar;
  }

  String getDefaultAvatarByGender(
    String? gender, {
    int? id,
    String? name,
  }) {
    if (defaultAvatarByGenderResolver != null) {
      return defaultAvatarByGenderResolver!(gender, id: id, name: name);
    }
    final g = (gender ?? '').toLowerCase().trim();
    if (g == 'أنثى' || g == 'انثى' || g == 'female' || g == 'f') {
      return defaultFemaleAvatar;
    }
    return defaultMaleAvatar;
  }

  String? getCurrentUserGender() => currentUserGenderGetter?.call();

  String? getCurrentClientAvatar() => currentClientAvatarGetter?.call();

  String? getActiveLoggedInExpertAvatar() => activeExpertAvatarGetter?.call();

  String formatParticipantShortName(String fullName) {
    if (participantShortNameFormatter != null) {
      return participantShortNameFormatter!(fullName);
    }
    final clean = fullName.replaceAll(RegExp(r'[*_#`~]+'), '').trim();
    if (clean.isEmpty || clean == 'null') return 'المتخصص';
    return clean;
  }
}
