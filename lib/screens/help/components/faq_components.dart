import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class FaqTile extends StatelessWidget {
  final String question;
  final String answer;
  final bool open;
  final VoidCallback? onTap;

  const FaqTile({
    super.key,
    required this.question,
    required this.answer,
    required this.open,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    question,
                    style: pjs(
                      size: 14.5,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                ),
                Icon(
                  open ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                  size: 22,
                  color: const Color(0xFF9CA3AF),
                ),
              ],
            ),
            if (open) ...[
              const SizedBox(height: 10),
              Text(
                answer,
                style: pjs(
                  size: 13,
                  weight: FontWeight.w400,
                  color: const Color(0xFF6B7280),
                  height: 20 / 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ContactSupportCard extends StatelessWidget {
  final VoidCallback? onTap;

  const ContactSupportCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.backgroundMint.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.support_agent_rounded,
                  size: 22, color: AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contact Support',
                    style: pjs(
                      size: 14.5,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  Text(
                    'We usually reply within 24 hours',
                    style: pjs(
                      size: 12,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                size: 22, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}
