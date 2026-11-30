import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

// ---------------------------------------------------------------------------
// Contact Support
// ---------------------------------------------------------------------------
class ContactSupportScreen extends StatefulWidget {
  const ContactSupportScreen({super.key});

  @override
  State<ContactSupportScreen> createState() => _ContactSupportScreenState();
}

class _ContactSupportScreenState extends State<ContactSupportScreen> {
  String _topic = 'General question';
  final _message = TextEditingController();

  static const _topics = [
    'General question',
    'Billing & subscription',
    'Documents & fax',
    'Report a bug',
  ];

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Contact Support',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const IconTile(icon: Icons.support_agent_rounded, size: 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Send us a message and we’ll get back to you by email within 24 hours.',
                    style: uiText(
                      size: 12.5,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                      height: 19 / 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'What can we help with?',
            style: uiText(
              size: 14,
              weight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          for (final t in _topics)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SelectRow(
                title: t,
                selected: _topic == t,
                onTap: () => setState(() => _topic = t),
              ),
            ),
          const SizedBox(height: 14),
          Text(
            'Message',
            style: uiText(
              size: 13,
              weight: FontWeight.w600,
              color: const Color(0xFF374151),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: TextField(
              controller: _message,
              maxLines: 5,
              style: uiText(size: 14, color: const Color(0xFF111827)),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Describe the issue…',
                hintStyle: uiText(size: 14, color: const Color(0xFF9CA3AF)),
              ),
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Send Message',
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.contactSent),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Message Sent
// ---------------------------------------------------------------------------
class ContactSentScreen extends StatelessWidget {
  const ContactSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Message Sent',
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
              child: const Icon(Icons.mark_email_read_outlined,
                  size: 52, color: Color(0xFF10B981)),
            ),
            const SizedBox(height: 24),
            Text(
              'Thanks for reaching out',
              textAlign: TextAlign.center,
              style: uiText(
                size: 21,
                weight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Our support team has your message and will reply to your email within 24 hours.',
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
                text: 'Back to Help',
                onPressed: () => Navigator.of(context)
                    .pushReplacementNamed(AppRoutes.helpFaq),
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => Navigator.of(context)
                  .pushNamedAndRemoveUntil(AppRoutes.home, (_) => false),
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
