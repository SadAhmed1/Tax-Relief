import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';
import 'components/tax_service_tiles.dart';

class IrsServicesScreen extends StatelessWidget {
  const IrsServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'IRS Services',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need help from the IRS?',
                  style: uiText(
                    size: 18,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Call the IRS or visit their official website for questions about refunds, notices and payments.',
                  style: uiText(
                    size: 13,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 20 / 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ServiceActionTile(
            icon: Icons.phone_in_talk_outlined,
            title: 'Call the IRS',
            subtitle: '1-800-829-1040 · Mon–Fri, 7am–7pm',
            trailing: 'Call',
            onTap: () => showInfoSnack(context, 'Calling 1-800-829-1040…'),
          ),
          const SizedBox(height: 12),
          ServiceActionTile(
            icon: Icons.language_rounded,
            title: 'IRS Website',
            subtitle: 'irs.gov · Forms, refunds and payments',
            trailing: 'Open',
            onTap: () => showInfoSnack(context, 'Opening irs.gov…'),
          ),
          const SizedBox(height: 12),
          ServiceActionTile(
            icon: Icons.location_on_outlined,
            title: 'Nearby Offices',
            subtitle: 'Find a Taxpayer Assistance Center',
            trailing: 'View',
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.nearbyOffices),
          ),
          const SizedBox(height: 18),
          Text(
            'TaxRelief gpt. is not affiliated with the IRS. Information is for general guidance only.',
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
