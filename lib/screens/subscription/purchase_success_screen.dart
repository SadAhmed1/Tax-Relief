import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class PurchaseSuccessScreen extends StatelessWidget {
  const PurchaseSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Purchase Complete',
      scrollable: false,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: Color(0xFFE7F8F0),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded,
                  size: 54, color: Color(0xFF10B981)),
            ),
            const SizedBox(height: 24),
            Text(
              'You’re all set!',
              textAlign: TextAlign.center,
              style: uiText(
                size: 22,
                weight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your Pro plan is active. Enjoy unlimited AI chat and premium tax resources.',
              textAlign: TextAlign.center,
              style: uiText(
                size: 13,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
                height: 20 / 13,
              ),
            ),
            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                text: 'Start Exploring',
                onPressed: () => Navigator.of(context)
                    .pushReplacementNamed(AppRoutes.home),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
