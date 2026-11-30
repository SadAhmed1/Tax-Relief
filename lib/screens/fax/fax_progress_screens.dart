import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class SendingFaxScreen extends StatefulWidget {
  const SendingFaxScreen({super.key});

  @override
  State<SendingFaxScreen> createState() => _SendingFaxScreenState();
}

class _SendingFaxScreenState extends State<SendingFaxScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.faxSent);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Sending Fax',
      scrollable: false,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                shape: BoxShape.circle,
              ),
              child: const Padding(
                padding: EdgeInsets.all(32),
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Sending your fax...',
              style: uiText(
                size: 19,
                weight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'This usually takes a few seconds.',
              style: uiText(
                size: 13,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FaxSentScreen extends StatelessWidget {
  const FaxSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Fax Sent',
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
              'Fax sent successfully',
              textAlign: TextAlign.center,
              style: uiText(
                size: 21,
                weight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your fax has been delivered. You can track it in Fax History.',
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
                text: 'View Fax History',
                onPressed: () => Navigator.of(context)
                    .pushReplacementNamed(AppRoutes.faxHistory),
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () =>
                  Navigator.of(context).pushReplacementNamed(AppRoutes.home),
              child: Text(
                'Back to Home',
                style: uiText(
                  size: 13.5,
                  weight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
