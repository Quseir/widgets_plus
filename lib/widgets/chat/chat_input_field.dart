import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'chat_host_config.dart';
import 'chat_theme.dart';

/// حقل إدخال الرسائل الموحد بين تطبيق طمأنينة ولوحة التحكم
class ChatInputField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final bool isEditing;
  final VoidCallback onSend;
  final Widget? replyWidget;
  final VoidCallback? onGiftTap;
  final String currentPerspective;
  final bool isSupportMode;
  final VoidCallback? onTap;
  final Function(Map<String, dynamic> recordData)? onSendVoice;
  final ValueNotifier<bool>? externalRecordingNotifier;
  final WPChatVoiceRecorderHandle Function()? voiceRecorderFactory;

  const ChatInputField({
    super.key,
    required this.controller,
    this.focusNode,
    this.isEditing = false,
    required this.onSend,
    this.currentPerspective = 'user',
    this.isSupportMode = false,
    this.replyWidget,
    this.onGiftTap,
    this.onTap,
    this.onSendVoice,
    this.externalRecordingNotifier,
    this.voiceRecorderFactory,
  });

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  static const int maxMessageLength = 300;
  ValueNotifier<bool>? _showSendIconNotifier;
  ValueNotifier<String>? _randomHintTextNotifier;
  WPChatVoiceRecorderHandle? _voiceRecorder;
  ValueNotifier<bool>? _isRecordingModeNotifier;
  bool _isStartingRecording = false;

  ValueNotifier<bool> get showSendIconNotifier =>
      _showSendIconNotifier ??= ValueNotifier<bool>(
        widget.controller.text.trim().isNotEmpty,
      );

  ValueNotifier<String> get randomHintTextNotifier =>
      _randomHintTextNotifier ??= ValueNotifier<String>(_pickRandomHint());

  WPChatVoiceRecorderHandle? get voiceRecorder => _voiceRecorder ??=
      (widget.voiceRecorderFactory ??
              WPChatHostConfig.instance.voiceRecorderFactory)
          ?.call();

  ValueNotifier<bool> get isRecordingModeNotifier =>
      _isRecordingModeNotifier ??= ValueNotifier<bool>(false);

  static const List<String> _userHintTexts = [
    'ماذا يدور في ذهنك؟',
    'شاركنا ما يشغل بالك هنا...',
    'المتخصص بانتظار استفسارك...',
    'اطرح تفاصيل استشارتك بكل راحة...',
    'اكتب ما تريد استيضاحه هنا...',
    'اطرح استفسارك أو طلبك هنا...',
  ];

  static const List<String> _expertHintTexts = [
    'اكتب إجابتك وتوجيهك هنا...',
    'اطرح أسئلة استيضاحية للحالة...',
    'قدّم الدعم والإرشاد المناسب...',
    'اكتب رأيك المتخصص ونصيحتك...',
    'وجّه المستشير بالخطوات العملية...',
  ];

  static const List<String> _adminHintTexts = [
    'صحح معلومة أو وجه إرشاداً...',
    'وضح للمستخدم ما أغفله المتخصص...',
    'اكتب تعقيباً لتوضيح معلومة...',
    'قدّم تنبيهاً أو تدخلاً إدارياً...',
    'اكتب تعقيباً لضمان جودة الجلسة...',
  ];

  static const List<String> _supportHintTexts = [
    'اكتب رد إدارة طمأنينة للمستخدم...',
    'وضّح للمستخدم الإجراء أو الرد هنا...',
    'ساعد المستخدم بتوجيه واضح ومباشر...',
    'اكتب رسالتك أو اضغط مطولاً للتسجيل الصوتي...',
  ];

  String _pickRandomHint() {
    final random = Random();
    if (widget.isSupportMode) {
      return _supportHintTexts[random.nextInt(_supportHintTexts.length)];
    }
    if (widget.currentPerspective == 'user') {
      return _userHintTexts[random.nextInt(_userHintTexts.length)];
    } else if (widget.currentPerspective == 'admin') {
      return _adminHintTexts[random.nextInt(_adminHintTexts.length)];
    } else {
      return _expertHintTexts[random.nextInt(_expertHintTexts.length)];
    }
  }

  @override
  void initState() {
    super.initState();
    _showSendIconNotifier = ValueNotifier<bool>(
      widget.controller.text.trim().isNotEmpty,
    );
    _randomHintTextNotifier = ValueNotifier<String>(_pickRandomHint());
    _isRecordingModeNotifier = ValueNotifier<bool>(false);
    widget.controller.addListener(_onTextChanged);
    widget.externalRecordingNotifier?.addListener(_onExternalRecordingChanged);
    voiceRecorder?.checkMicAvailability();
  }

  @override
  void didUpdateWidget(covariant ChatInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onTextChanged);
      widget.controller.addListener(_onTextChanged);
      final bool isNotEmpty = widget.controller.text.trim().isNotEmpty;
      if (showSendIconNotifier.value != isNotEmpty) {
        showSendIconNotifier.value = isNotEmpty;
      }
    }
    if (((oldWidget.voiceRecorderFactory == null) !=
                (widget.voiceRecorderFactory == null) ||
            _voiceRecorder == null) &&
        !isRecordingModeNotifier.value &&
        !_isStartingRecording) {
      _voiceRecorder?.dispose();
      _voiceRecorder = (widget.voiceRecorderFactory ??
              WPChatHostConfig.instance.voiceRecorderFactory)
          ?.call();
      _voiceRecorder?.checkMicAvailability();
    }
    if (oldWidget.externalRecordingNotifier != widget.externalRecordingNotifier) {
      oldWidget.externalRecordingNotifier?.removeListener(
        _onExternalRecordingChanged,
      );
      widget.externalRecordingNotifier?.addListener(_onExternalRecordingChanged);
    }
    if (oldWidget.currentPerspective != widget.currentPerspective ||
        oldWidget.isSupportMode != widget.isSupportMode) {
      randomHintTextNotifier.value = _pickRandomHint();
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    widget.externalRecordingNotifier?.removeListener(
      _onExternalRecordingChanged,
    );
    _showSendIconNotifier?.dispose();
    _randomHintTextNotifier?.dispose();
    _isRecordingModeNotifier?.dispose();
    _voiceRecorder?.dispose();
    super.dispose();
  }

  Future<void> _onExternalRecordingChanged() async {
    final ext = widget.externalRecordingNotifier;
    if (ext == null || !mounted || voiceRecorder == null) return;
    final bool wantRecord = ext.value;
    if (wantRecord && !isRecordingModeNotifier.value && !_isStartingRecording) {
      _isStartingRecording = true;
      bool started = false;
      try {
        started = await voiceRecorder!.startRecording();
      } finally {
        _isStartingRecording = false;
      }
      if (!mounted) return;
      if (!ext.value) {
        if (started) {
          await voiceRecorder?.cancelRecording();
        }
        return;
      }
      if (started) {
        isRecordingModeNotifier.value = true;
      } else {
        ext.value = false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'تعذر الوصول إلى الميكروفون، يرجى منح الإذن للتسجيل.',
            ),
            backgroundColor: Color(0xFFD32F2F),
          ),
        );
      }
    } else if (!wantRecord && isRecordingModeNotifier.value) {
      isRecordingModeNotifier.value = false;
      await voiceRecorder?.cancelRecording();
    }
  }

  void _onTextChanged() {
    final bool isNotEmpty = widget.controller.text.trim().isNotEmpty;
    if (showSendIconNotifier.value != isNotEmpty) {
      showSendIconNotifier.value = isNotEmpty;
    }
  }

  void _showQuickEmojiPicker(BuildContext context, bool isDark) {
    const emojis = [
      '😊',
      '🤍',
      '🌸',
      '✨',
      '🙏',
      '🌹',
      '💚',
      '🌿',
      '👏',
      '👍',
      '🌟',
      '💐',
      '🕊️',
      '☀️',
      '🌷',
      '🤝',
    ];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            decoration: BoxDecoration(
              color:
                  isDark ? WPChatColors.darkElevatedSurface : Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: emojis.map((emoji) {
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    if (!mounted) {
                      Navigator.pop(sheetCtx);
                      return;
                    }
                    final text = widget.controller.text;
                    final sel = widget.controller.selection;
                    final int start =
                        (sel.isValid ? sel.start : text.length).clamp(0, text.length);
                    final int end =
                        (sel.isValid ? sel.end : text.length).clamp(start, text.length);
                    final newText = text.replaceRange(start, end, emoji);
                    if (newText.length <= maxMessageLength) {
                      widget.controller.value = TextEditingValue(
                        text: newText,
                        selection: TextSelection.collapsed(
                          offset: start + emoji.length,
                        ),
                      );
                    }
                    Navigator.pop(sheetCtx);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(emoji, style: const TextStyle(fontSize: 26)),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isRecordingModeNotifier,
      builder: (context, isRecordingMode, _) {
        if (isRecordingMode && voiceRecorder != null) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: voiceRecorder!.buildRecordingBar(
              onCancel: () {
                if (mounted) {
                  isRecordingModeNotifier.value = false;
                }
                widget.externalRecordingNotifier?.value = false;
              },
              onSend: (recordData) {
                if (mounted) {
                  isRecordingModeNotifier.value = false;
                }
                widget.externalRecordingNotifier?.value = false;
                widget.onSendVoice?.call(recordData);
              },
            ),
          );
        }

        final bool isDark = Theme.of(context).brightness == Brightness.dark;
        return Padding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: isDark ? WPChatColors.darkCardSurface : Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: isDark
                        ? Border.all(color: WPChatColors.darkBorder)
                        : null,
                    boxShadow: isDark
                        ? const []
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.replyWidget != null) widget.replyWidget!,
                      ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.emoji_emotions_outlined,
                                color: isDark
                                    ? WPChatColors.darkTextSecondary
                                    : const Color(0xFF8696A0),
                              ),
                              onPressed: () =>
                                  _showQuickEmojiPicker(context, isDark),
                            ),
                            Expanded(
                              child: ValueListenableBuilder<String>(
                                valueListenable: randomHintTextNotifier,
                                builder: (context, hintText, _) => TextField(
                                  controller: widget.controller,
                                  focusNode: widget.focusNode,
                                  onTap: widget.onTap,
                                  scrollPadding: EdgeInsets.zero,
                                  textAlign: TextAlign.start,
                                  cursorColor: isDark
                                      ? WPChatColors.darkGoldenPrimary
                                      : WPChatColors.brandTeal,
                                  maxLines: 5,
                                  minLines: 1,
                                  maxLength: maxMessageLength,
                                  maxLengthEnforcement:
                                      MaxLengthEnforcement.enforced,
                                  buildCounter: (
                                    _, {
                                    required currentLength,
                                    required isFocused,
                                    required maxLength,
                                  }) =>
                                      null,
                                  style: TextStyle(
                                    color: isDark
                                        ? WPChatColors.darkTextPrimary
                                        : Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: hintText,
                                    hintMaxLines: 1,
                                    hintStyle: TextStyle(
                                      color: isDark
                                          ? WPChatColors.darkTextSecondary
                                          : const Color(0xFF8696A0),
                                      fontWeight: FontWeight.normal,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    errorBorder: InputBorder.none,
                                    disabledBorder: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ValueListenableBuilder<bool>(
                valueListenable: showSendIconNotifier,
                builder: (context, showSendIcon, _) {
                  return ValueListenableBuilder<bool>(
                    valueListenable:
                        voiceRecorder?.micUnavailableListenable ??
                            const _AlwaysFalseListenable(),
                    builder: (context, isMicUnavailable, _) {
                      final bool isEditMode = widget.isEditing;
                      final bool hasVoiceSupport =
                          widget.onSendVoice != null && voiceRecorder != null;
                      final bool isMicDisabled =
                          !isEditMode && !showSendIcon && isMicUnavailable;
                      final bool canTriggerAction = isEditMode
                          ? showSendIcon
                          : (showSendIcon ||
                              (hasVoiceSupport && !isMicUnavailable));
                      return GestureDetector(
                        onTap: () async {
                                if (isEditMode) {
                                  if (showSendIcon) {
                                    widget.onSend();
                                  }
                                  return;
                                }
                                if (showSendIcon) {
                                  widget.onSend();
                                } else if (hasVoiceSupport &&
                                    !_isStartingRecording) {
                                  _isStartingRecording = true;
                                  bool started = false;
                                  try {
                                    started =
                                        await voiceRecorder!.startRecording();
                                  } finally {
                                    _isStartingRecording = false;
                                  }
                                  if (!context.mounted) return;
                                  if (started) {
                                    isRecordingModeNotifier.value = true;
                                    widget.externalRecordingNotifier?.value =
                                        true;
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'تعذر الوصول إلى الميكروفون، يرجى منح الإذن للتسجيل.',
                                        ),
                                        backgroundColor: Color(0xFFD32F2F),
                                      ),
                                    );
                                  }
                                }
                              },
                        child: ValueListenableBuilder<TextEditingValue>(
                          valueListenable: widget.controller,
                          builder: (context, textVal, buttonChild) {
                            final int len = textVal.text.length;
                            final double progress =
                                (len / maxMessageLength).clamp(0.0, 1.0);
                            final int remaining = maxMessageLength - len;
                            final bool showRemaining = len >= 270;
                            final bool isAtLimit = len >= maxMessageLength;
                            final Color lightRingColor = isAtLimit
                                ? Colors.redAccent
                                : (showRemaining
                                    ? Colors.orange
                                    : WPChatColors.brandTeal);

                            return SizedBox(
                              width: 54,
                              height: 54,
                              child: Stack(
                                alignment: Alignment.center,
                                clipBehavior: Clip.none,
                                children: [
                                  if (len > 0)
                                    SizedBox(
                                      width: 54,
                                      height: 54,
                                      child: isDark
                                          ? CustomPaint(
                                              painter: _CharcoalGoldRingPainter(
                                                progress: progress,
                                              ),
                                            )
                                          : CircularProgressIndicator(
                                              value: progress,
                                              strokeWidth: 2.5,
                                              backgroundColor: lightRingColor
                                                  .withValues(alpha: 0.18),
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                lightRingColor,
                                              ),
                                            ),
                                    ),
                                  buttonChild!,
                                  if (showRemaining)
                                    PositionedDirectional(
                                      top: -6,
                                      end: -4,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 1.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? (isAtLimit
                                                  ? WPChatColors
                                                      .darkGoldenPrimary
                                                  : WPChatColors
                                                      .darkElevatedSurface)
                                              : (isAtLimit
                                                  ? Colors.redAccent
                                                  : Colors.orange),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                            color: isDark
                                                ? WPChatColors.darkGoldenPrimary
                                                : Colors.white,
                                            width: 1.2,
                                          ),
                                        ),
                                        child: Text(
                                          '$remaining',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: isDark
                                                ? (isAtLimit
                                                    ? WPChatColors
                                                        .darkButtonTextOnGold
                                                    : WPChatColors
                                                        .darkChampagneBright)
                                                : Colors.white,
                                            height: 1.1,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            );
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              gradient: (!isMicDisabled &&
                                      isDark &&
                                      canTriggerAction)
                                  ? const LinearGradient(
                                      colors: [
                                        WPChatColors.darkChampagneBright,
                                        WPChatColors.darkGoldenPrimary,
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    )
                                  : null,
                              color: isMicDisabled
                                  ? const Color(0xFFD32F2F)
                                  : (isDark
                                      ? (canTriggerAction
                                          ? null
                                          : WPChatColors.darkElevatedSurface)
                                      : (canTriggerAction
                                          ? WPChatColors.brandTeal
                                          : WPChatColors.brandTeal
                                              .withValues(alpha: 0.45))),
                              border: (!isMicDisabled &&
                                      isDark &&
                                      !canTriggerAction)
                                  ? Border.all(color: WPChatColors.darkBorder)
                                  : null,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                transitionBuilder: (child, animation) =>
                                    ScaleTransition(
                                        scale: animation, child: child),
                                child: Icon(
                                  isEditMode
                                      ? Icons.check_rounded
                                      : (showSendIcon
                                          ? Icons.send
                                          : (isMicUnavailable
                                              ? Icons.mic_off_rounded
                                              : Icons.mic)),
                                  key: ValueKey<String>(
                                    isEditMode
                                        ? 'edit_check'
                                        : (showSendIcon
                                            ? 'send'
                                            : (isMicUnavailable
                                                ? 'mic_off'
                                                : 'mic')),
                                  ),
                                  color: isMicDisabled
                                      ? Colors.white
                                      : (isDark
                                          ? (canTriggerAction
                                              ? WPChatColors
                                                  .darkButtonTextOnGold
                                              : WPChatColors.darkTextSecondary)
                                          : Colors.white),
                                  size: isEditMode ? 24 : 22,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CharcoalGoldRingPainter extends CustomPainter {
  final double progress;

  const _CharcoalGoldRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    const double strokeWidth = 2.6;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (size.width - strokeWidth) / 2;
    final Rect rect = Rect.fromCircle(center: center, radius: radius);

    final Paint trackPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;

    final double sweepAngle = 2 * pi * progress;
    final Paint arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0.0,
        endAngle: 2 * pi,
        stops: [0.0, progress.clamp(0.08, 1.0)],
        colors: const [
          WPChatColors.charcoalBottom,
          WPChatColors.darkChampagneBright,
        ],
        transform: const GradientRotation(-pi / 2),
      ).createShader(rect);

    canvas.drawArc(rect, -pi / 2, sweepAngle, false, arcPaint);
  }

  @override
  bool shouldRepaint(covariant _CharcoalGoldRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _AlwaysFalseListenable extends ValueListenable<bool> {
  const _AlwaysFalseListenable();

  @override
  bool get value => false;

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}
}
