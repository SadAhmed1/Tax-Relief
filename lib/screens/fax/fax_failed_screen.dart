import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class FaxFailedScreen extends StatelessWidget {
  const FaxFailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Fax Failed',
      scrollable: false,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: Color(0xFFFEF2F2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.error_outline_rounded,
                  size: 54, color: Color(0xFFDC2626)),
            ),
            const SizedBox(height: 24),
            Text(
              'Fax failed to send',
              textAlign: TextAlign.center,
              style: uiText(
                size: 21,
                weight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'The number may be busy or invalid. No charge was made. Please try again.',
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
                text: 'Try Again',
                onPressed: () => Navigator.of(context)
                    .pushReplacementNamed(AppRoutes.sendFax),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
