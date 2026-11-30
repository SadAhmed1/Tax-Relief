import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/ui_kit.dart';
import '../ai_chat/ai_chat_widgets.dart';

class TaxServicesScreen extends StatefulWidget {
  const TaxServicesScreen({super.key});

  @override
  State<TaxServicesScreen> createState() => _TaxServicesScreenState();
}

class _TaxServicesScreenState extends State<TaxServicesScreen> {
  int _navIndex = 1;

  static const _services = [
    (Icons.phone_in_talk_outlined, 'IRS Services', 'Call & website links',
        AppRoutes.irsServices),
    (Icons.location_on_outlined, 'Nearby Tax Offices', 'Find offices near you',
        AppRoutes.nearbyOffices),
    (Icons.account_balance_outlined, 'State Tax Agency', 'Select your state',
        AppRoutes.stateAgency),
    (Icons.badge_outlined, 'ID.me Account', 'Verify your identity',
        AppRoutes.idmeAccount),
    (Icons.payment_outlined, 'Payment Portal', 'Pay your tax bill',
        AppRoutes.paymentPortal),
    (Icons.description_outlined, 'IRS Forms', 'Browse & download forms',
        AppRoutes.irsForms),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          bottom: false,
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
                      'Tax Services',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                  itemCount: _services.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final s = _services[index];
                    return AppCard(
                      onTap: () => Navigator.of(context).pushNamed(s.$4),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          IconTile(icon: s.$1, size: 48),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.$2,
                                  style: pjs(
                                    size: 15,
                                    weight: FontWeight.w700,
                                    color: const Color(0xFF111827),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  s.$3,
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
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).pushReplacementNamed(AppRoutes.home);
            return;
          }
          if (index == 2) {
            Navigator.of(context).pushNamed(AppRoutes.aiChat);
            return;
          }
          if (index == 3) {
            Navigator.of(context).pushNamed(AppRoutes.documents);
            return;
          }
          if (index == 4) {
            Navigator.of(context).pushNamed(AppRoutes.profile);
            return;
          }
          setState(() => _navIndex = index);
        },
      ),
    );
  }
}
