import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class FaxDetailsScreen extends StatelessWidget {
  const FaxDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Fax Details',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const IconTile(
                      icon: Icons.check_circle_outline_rounded,
                      size: 52,
                      background: Color(0xFFE7F8F0),
                      iconColor: Color(0xFF10B981),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Delivered',
                        style: uiText(
                          size: 18,
                          weight: FontWeight.w800,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _DetailRow(label: 'Recipient', value: 'IRS – Form 1040'),
                _DetailRow(label: 'Fax number', value: '+1 (800) 829-1040'),
                _DetailRow(label: 'Pages', value: '4'),
                _DetailRow(label: 'Sent', value: 'Feb 24, 2024 · 9:41 AM'),
                _DetailRow(label: 'Status', value: 'Delivered'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Send Again',
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.sendFax),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: uiText(
                size: 12.5,
                weight: FontWeight.w400,
                color: const Color(0xFF9CA3AF),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: uiText(
                size: 13,
                weight: FontWeight.w600,
                color: const Color(0xFF111827),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
