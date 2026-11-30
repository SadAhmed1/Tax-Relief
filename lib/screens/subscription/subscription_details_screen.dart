import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class SubscriptionDetailsScreen extends StatelessWidget {
  const SubscriptionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Subscription Details',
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
                      icon: Icons.workspace_premium_rounded,
                      size: 52,
                      background: Color(0xFFFEF3C7),
                      iconColor: Color(0xFFD97706),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pro Plan',
                            style: uiText(
                              size: 18,
                              weight: FontWeight.w800,
                              color: const Color(0xFF111827),
                            ),
                          ),
                          Text(
                            'Annual · renews Mar 1, 2025',
                            style: uiText(
                              size: 12,
                              weight: FontWeight.w400,
                              color: const Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7F8F0),
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Text(
                        'Active',
                        style: uiText(
                          size: 11,
                          weight: FontWeight.w700,
                          color: const Color(0xFF10B981),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _Row(label: 'Plan', value: 'Pro'),
                _Row(label: 'Billing cycle', value: 'Annual'),
                _Row(label: 'Amount', value: '\$79.99 / year'),
                _Row(label: 'Next payment', value: 'Mar 1, 2025'),
                _Row(label: 'AI credits', value: '640 / 700 left'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Manage Subscription',
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.subscription),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Cancel anytime from Manage Subscription.',
              style: uiText(
                size: 11.5,
                weight: FontWeight.w400,
                color: const Color(0xFF9CA3AF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;

  const _Row({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: uiText(
                size: 12.5,
                weight: FontWeight.w400,
                color: const Color(0xFF9CA3AF),
              ),
            ),
          ),
          Text(
            value,
            style: uiText(
              size: 13,
              weight: FontWeight.w600,
              color: const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}
