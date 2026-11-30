import 'package:flutter/material.dart';

import '../../widgets/ui_kit.dart';
import 'components/tax_service_tiles.dart';

class IdmeAccountScreen extends StatelessWidget {
  const IdmeAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'ID.me Account',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const IconTile(
                  icon: Icons.verified_user_outlined,
                  size: 64,
                  radius: 20,
                ),
                const SizedBox(height: 16),
                Text(
                  'Verify your identity',
                  textAlign: TextAlign.center,
                  style: uiText(
                    size: 20,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'ID.me is a secure identity provider used by the IRS and state agencies. Connect your account to file faster.',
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
                    text: 'Continue with ID.me',
                    onPressed: () =>
                        showInfoSnack(context, 'Connecting to ID.me…'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const ServiceInfoGrid(items: [
            ('Status', 'Not connected'),
            ('Security', 'Bank-level'),
            ('Time', '~5 min'),
          ]),
          const SizedBox(height: 16),
          Text(
            'We never store your ID.me password. Verification is handled securely by ID.me.',
            style: uiText(
              size: 11.5,
              weight: FontWeight.w400,
              color: const Color(0xFF9CA3AF),
              height: 18 / 11.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Payment Portal
// ---------------------------------------------------------------------------
class PaymentPortalScreen extends StatefulWidget {
  const PaymentPortalScreen({super.key});

  @override
  State<PaymentPortalScreen> createState() => _PaymentPortalScreenState();
}

class _PaymentPortalScreenState extends State<PaymentPortalScreen> {
  String _method = 'Bank account';

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Payment Portal',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Amount due',
                  style: uiText(
                    size: 13,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$1,284.00',
                  style: uiText(
                    size: 32,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                    height: 38 / 32,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Text(
                    'Due Apr 15, 2024',
                    style: uiText(
                      size: 11,
                      weight: FontWeight.w600,
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Payment method',
            style: uiText(
              size: 14,
              weight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          for (final m in ['Bank account', 'Debit card', 'Credit card'])
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SelectRow(
                title: m,
                selected: _method == m,
                onTap: () => setState(() => _method = m),
              ),
            ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Pay \$1,284.00',
              onPressed: () =>
                  showInfoSnack(context, 'Opening secure payment portal…'),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Payments are processed by the IRS and state agencies. TaxRelief gpt. does not handle your card details.',
            style: uiText(
              size: 11.5,
              weight: FontWeight.w400,
              color: const Color(0xFF9CA3AF),
              height: 18 / 11.5,
            ),
          ),
        ],
      ),
    );
  }
}
