import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class TrialExpiredScreen extends StatelessWidget {
  const TrialExpiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Trial Expired',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                const IconTile(
                  icon: Icons.lock_clock_rounded,
                  size: 72,
                  radius: 22,
                  background: Color(0xFFFEF3C7),
                  iconColor: Color(0xFFD97706),
                ),
                const SizedBox(height: 18),
                Text(
                  'Your free trial has ended',
                  textAlign: TextAlign.center,
                  style: uiText(
                    size: 21,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Upgrade to keep using AI chat, tax tools and document editing without limits.',
                  textAlign: TextAlign.center,
                  style: uiText(
                    size: 13,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 20 / 13,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    text: 'Choose a Plan',
                    onPressed: () => Navigator.of(context)
                        .pushNamed(AppRoutes.subscription),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final f in [
            'Unlimited AI chat',
            'All tax tools & forms',
            'Priority support',
          ])
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded,
                      size: 18, color: AppColors.primary),
                  const SizedBox(width: 10),
                  Text(
                    f,
                    style: uiText(
                      size: 13.5,
                      weight: FontWeight.w500,
                      color: const Color(0xFF374151),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
