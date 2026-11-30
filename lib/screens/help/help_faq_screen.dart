import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/faq_components.dart';

class HelpFaqScreen extends StatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  State<HelpFaqScreen> createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends State<HelpFaqScreen> {
  int _openIndex = 0;

  static const _faqs = [
    ('How do AI credits work?', 'Each message uses 1 credit. Credits reset monthly on your plan.'),
    ('Is my data secure?', 'Yes. We never share your SSN, bank or card details.'),
    ('Can I cancel anytime?', 'Yes, cancel from your account settings at any time.'),
    ('How do I upload a document?', 'Go to Documents and tap the + button.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    CircularBackButton(
                      backgroundColor: Colors.white.withValues(alpha: 0.75),
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Help & FAQs',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                  itemCount: _faqs.length + 1,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    if (index == _faqs.length) {
                      return ContactSupportCard(
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.contactSupport),
                      );
                    }
                    final faq = _faqs[index];
                    final open = index == _openIndex;
                    return FaqTile(
                      question: faq.$1,
                      answer: faq.$2,
                      open: open,
                      onTap: () => setState(() => _openIndex = open ? -1 : index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
