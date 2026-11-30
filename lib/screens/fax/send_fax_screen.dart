import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/fax_step.dart';

class SendFaxScreen extends StatefulWidget {
  const SendFaxScreen({super.key});

  @override
  State<SendFaxScreen> createState() => _SendFaxScreenState();
}

class _SendFaxScreenState extends State<SendFaxScreen> {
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
                      'Send Fax',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                  children: [
                    const FaxStep(
                      number: 1,
                      title: 'Select Document',
                      subtitle: 'Pick a file from your documents',
                      done: false,
                    ),
                    const SizedBox(height: 12),
                    const FaxStep(
                      number: 2,
                      title: 'Preview & Edit',
                      subtitle: 'Review and annotate before sending',
                      done: false,
                    ),
                    const SizedBox(height: 12),
                    const FaxStep(
                      number: 3,
                      title: 'Add Details',
                      subtitle: 'Recipient, subject and notes',
                      done: false,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context)
                            .pushNamed(AppRoutes.selectDocument),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E1F24),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Start New Fax',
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
                    GestureDetector(
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.faxHistory),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.history_rounded,
                                size: 22, color: AppColors.primary),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Fax History',
                                style: pjs(
                                  size: 14.5,
                                  weight: FontWeight.w600,
                                  color: const Color(0xFF111827),
                                ),
                              ),
                            ),
                            const Icon(Icons.chevron_right_rounded,
                                size: 20, color: Color(0xFF9CA3AF)),
                          ],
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
