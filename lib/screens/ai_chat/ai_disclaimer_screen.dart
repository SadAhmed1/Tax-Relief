import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/common_widgets.dart';
import 'ai_chat_widgets.dart';
import 'components/disclaimer_content.dart';
import 'new_chat_screen.dart';

class AiDisclaimerScreen extends StatefulWidget {
  const AiDisclaimerScreen({super.key});

  @override
  State<AiDisclaimerScreen> createState() => _AiDisclaimerScreenState();
}

class _AiDisclaimerScreenState extends State<AiDisclaimerScreen> {
  bool _agreed = true;

  static const _points = [
    (
      Icons.help_outline_rounded,
      'Not professional advice',
      'Answers are general guidance, not legal, financial or tax advice.',
    ),
    (
      Icons.check_rounded,
      'Double-check important decisions',
      'Confirm with a licensed tax professional or the IRS.',
    ),
    (
      Icons.shield_outlined,
      'Keep sensitive info private',
      'Never share your SSN, bank or card numbers in chat.',
    ),
    (
      Icons.access_time_rounded,
      'Rules change',
      'Tax laws change and your situation may differ.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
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
                      'AI Tax Assistant',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(26, 24, 26, 24),
                  children: [
                    const DisclaimerHero(),
                    const SizedBox(height: 22),
                    const DisclaimerPointsCard(points: _points),
                    const SizedBox(height: 18),
                    GestureDetector(
                      onTap: () => setState(() => _agreed = !_agreed),
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: _agreed
                                  ? AppColors.primary
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: _agreed
                                    ? AppColors.primary
                                    : const Color(0xFFD1D5DB),
                              ),
                            ),
                            child: _agreed
                                ? const Icon(Icons.check_rounded,
                                    size: 15, color: Colors.white)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'I understand and agree to the AI Disclaimer',
                              style: pjs(
                                size: 13.5,
                                weight: FontWeight.w400,
                                color: const Color(0xFF111827),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _agreed
                            ? () => Navigator.of(context).pushReplacement(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const NewChatScreen(),
                                  ),
                                )
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E1F24),
                          disabledBackgroundColor: const Color(0xFF9CA3AF),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Start Chatting',
                              style: pjs(
                                size: 15,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_rounded,
                                size: 18, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Text(
                        'Read full disclaimer',
                        style: pjs(
                          size: 13.5,
                          weight: FontWeight.w600,
                          color: AppColors.primary,
                        ).copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
