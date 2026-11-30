import 'dart:async';

import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_widgets.dart';
import 'components/chat_message_bubbles.dart';
import 'components/new_chat_sheets.dart';

class ChatConversationScreen extends StatefulWidget {
  final String? initialMessage;

  const ChatConversationScreen({super.key, this.initialMessage});

  @override
  State<ChatConversationScreen> createState() => _ChatConversationScreenState();
}

class _ChatConversationScreenState extends State<ChatConversationScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _thinking = false;
  Timer? _replyTimer;

  @override
  void initState() {
    super.initState();
    if (widget.initialMessage != null && widget.initialMessage!.isNotEmpty) {
      _messages.add(ChatMessage(sender: Sender.user, text: widget.initialMessage!));
      _thinking = true;
      _replyTimer = Timer(const Duration(milliseconds: 1100), _deliverReply);
    } else {
      _messages.addAll(const [
        ChatMessage(
          sender: Sender.user,
          text:
              'Can you explain how standard deductions and write-offs lower my taxable income?',
        ),
        ChatMessage(
          sender: Sender.ai,
          text:
              'Tax deductions directly reduce your **Adjusted Gross Income (AGI)**. If you make \$85,000 and claim the \$14,600 standard deduction, your taxable base drops to \$70,400, saving you thousands in higher tax brackets.',
          showStats: true,
        ),
        ChatMessage(
          sender: Sender.user,
          text: 'Give me a real-world example for mileage write-offs.',
        ),
      ]);
      _thinking = true;
      _replyTimer = Timer(const Duration(milliseconds: 1400), _deliverReply);
    }
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _deliverReply() {
    if (!mounted) return;
    setState(() {
      _thinking = false;
      _messages.add(const ChatMessage(
        sender: Sender.ai,
        text:
            'For 2024 the IRS standard mileage rate is 67¢ per mile. If you drove 5,000 miles for work, that is a **\$3,350 deduction** you can claim on Schedule C — as long as you keep a mileage log.',
      ));
    });
    _scrollToBottom();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    setState(() {
      _messages.add(ChatMessage(sender: Sender.user, text: text));
      _thinking = true;
    });
    _scrollToBottom();
    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 1200), _deliverReply);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              AiChatHeader(
                leading: AiCircleButton(
                  icon: Icons.arrow_back_rounded,
                  iconColor: const Color(0xFF111827),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                center: const AppLogo(width: 123, height: 41),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AiCircleButton(
                      icon: Icons.vertical_split_outlined,
                      size: 40,
                      iconColor: const Color(0xFF9CA3AF),
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.chatHistory),
                    ),
                    const SizedBox(width: 8),
                    AiCircleButton(
                      icon: Icons.add_circle_outline_rounded,
                      size: 40,
                      iconColor: const Color(0xFF9CA3AF),
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.newChat),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
                  itemCount: _messages.length + (_thinking ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= _messages.length) {
                      return const ThinkingBubble();
                    }
                    return MessageTile(message: _messages[index]);
                  },
                ),
              ),
              ChatComposer(
                controller: _controller,
                onSend: _send,
                onMic: () => showVoiceInputSheet(context),
                onAttach: () => showAttachSheet(context),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
