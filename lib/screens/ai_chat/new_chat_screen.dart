import 'package:flutter/material.dart';

import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen.dart';
import 'chat_history_screen.dart';
import 'components/new_chat_sheets.dart';

class NewChatScreen extends StatefulWidget {
  const NewChatScreen({super.key});

  @override
  State<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends State<NewChatScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startChat([String? message]) {
    final text = (message ?? _controller.text).trim();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatConversationScreen(initialMessage: text),
      ),
    );
  }

  void _openHistory() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ChatHistoryScreen()),
    );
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
                  icon: Icons.close_rounded,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                center: const AppLogo(width: 123, height: 41),
                trailing: AiCircleButton(
                  icon: Icons.history_rounded,
                  onTap: _openHistory,
                ),
              ),
              const SizedBox(height: 54),
              Text(
                'Hi, Kazuto! ✨',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 20,
                  weight: FontWeight.w600,
                  color: Colors.black,
                  height: 30 / 20,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'How can I assist you?',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 23,
                  weight: FontWeight.w700,
                  color: Colors.black,
                  height: 34 / 23,
                  letterSpacing: -0.575,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Your smart financial assistant is ready',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 12.5,
                  weight: FontWeight.w500,
                  color: const Color(0xFF979797),
                  height: 19 / 12.5,
                  letterSpacing: 0.313,
                ),
              ),
              const Spacer(),
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    PromptChip(
                      icon: Icons.search_rounded,
                      text: 'How can I reduce my income tax?',
                      onTap: () =>
                          _startChat('How can I reduce my income tax?'),
                    ),
                    const SizedBox(width: 8),
                    PromptChip(
                      icon: Icons.auto_awesome,
                      iconColor: const Color(0xFFF59E0B),
                      text: 'Tax deduction?',
                      onTap: () => _startChat('Tax deduction?'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ChatComposer(
                controller: _controller,
                onSend: () => _startChat(),
                onMic: () => _showVoiceSheet(context),
                onAttach: () => _showAttachSheet(context),
                showAttach: false,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

void _showVoiceSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const VoiceInputSheet(),
  );
}

void _showAttachSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const AttachSheet(),
  );
}
