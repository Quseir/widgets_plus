import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_plus/widgets_plus.dart';

void main() {
  testWidgets(
    'ChatAdminNoticeCard renders specialty approval classification and golden dark button',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: ChatAdminNoticeCard(
                message: const {
                  'title': 'اعتماد تخصص جديد',
                  'text': 'تم اعتماد تخصصكم بنجاح',
                  'created_at': '2026-11-28 14:30:00',
                  'metadata': {
                    'action_type': 'specialty_approved',
                    'reported_name': 'الاستشارات الأسرية',
                    'supervisor_name': 'إدارة طمأنينة',
                  },
                },
                onActionTap: () {},
              ),
            ),
          ),
        ),
      );

      expect(find.text('صفحة التخصص المعتمدة:'), findsOneWidget);
      expect(find.text('الاستشارات الأسرية'), findsOneWidget);
      expect(find.text('متابعة الإجراء الإداري'), findsOneWidget);
    },
  );

  testWidgets(
    'ChatBubble renders unified ChatReplyQuote standalone bubble in Dark Mode',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: const Scaffold(
            body: SingleChildScrollView(
              child: ChatBubble(
                text: 'أهلاً بك، تم الرد عليك.',
                isMe: true,
                senderName: 'إدارة طمأنينة',
                isSupervisor: true,
                time: '02:40 م',
                repliedTo: {
                  'id': 10,
                  'text': 'أحتاج مساعدة بخصوص التخصص',
                  'isMe': false,
                  'senderName': 'أحمد',
                  'isClientMessage': true,
                },
              ),
            ),
          ),
        ),
      );

      expect(find.text('لقد قمت بالرد على أحمد'), findsOneWidget);
      expect(find.text('أحتاج مساعدة بخصوص التخصص'), findsOneWidget);
      expect(find.text('أهلاً بك، تم الرد عليك.'), findsOneWidget);
    },
  );

  testWidgets(
    'ChatInputField, ChatWelcomeCard, ChatWithdrawalCard, and ChatMessageActionBar build cleanly',
    (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const ChatWelcomeCard(
                    message: {
                      'clientName': 'سارة',
                      'created_at': '2026-11-28 12:00:00',
                    },
                  ),
                  const ChatWithdrawalCard(
                    message: {
                      'request_no': 'WR-101',
                      'amount': 250,
                      'metadata': {
                        'status': 'transferred',
                        'bank_name': 'مصرف الراجحي',
                        'iban': 'SA1234567890123456789012',
                      },
                    },
                  ),
                  ChatInputField(
                    controller: controller,
                    onSend: () {},
                  ),
                  ChatMessageActionBar(
                    isMe: true,
                    onClose: () {},
                    onDetails: () {},
                    onReply: () {},
                    onCopy: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('استكشف المتخصصين وابدأ جلستك 🌿'), findsOneWidget);
      expect(find.text('طلب سحب أموال'), findsOneWidget);
      expect(find.byType(ChatInputField), findsOneWidget);
      expect(find.byType(ChatMessageActionBar), findsOneWidget);
    },
  );

  testWidgets('ChatMessagesLoadingSkeleton builds in light and dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ChatMessagesLoadingSkeleton()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(ChatMessagesLoadingSkeleton), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: const Scaffold(body: ChatMessagesLoadingSkeleton()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(ChatMessagesLoadingSkeleton), findsOneWidget);
  });
}
