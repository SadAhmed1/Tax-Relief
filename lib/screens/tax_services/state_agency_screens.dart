import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';
import 'components/tax_service_tiles.dart';

class StateAgencySelectScreen extends StatefulWidget {
  const StateAgencySelectScreen({super.key});

  @override
  State<StateAgencySelectScreen> createState() =>
      _StateAgencySelectScreenState();
}

class _StateAgencySelectScreenState extends State<StateAgencySelectScreen> {
  String _query = '';
  String? _selected;

  static const _states = [
    'California', 'Texas', 'Florida', 'New York', 'Illinois',
    'Pennsylvania', 'Ohio', 'Georgia', 'North Carolina', 'Michigan',
    'New Jersey', 'Virginia', 'Washington', 'Arizona', 'Massachusetts',
  ];

  void _openDetails(String state) {
    Navigator.of(context)
        .pushNamed(AppRoutes.stateAgencyDetails, arguments: state);
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _states
        .where((s) => s.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return SectionScaffold(
      title: 'State Tax Agency',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(Icons.search_rounded,
                    size: 20, color: Color(0xFF9CA3AF)),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    style: uiText(size: 14, color: const Color(0xFF111827)),
                    decoration: InputDecoration.collapsed(
                      hintText: 'Search your state...',
                      hintStyle: uiText(
                        size: 14,
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < filtered.length; i++) ...[
            SelectRow(
              title: filtered[i],
              selected: _selected == filtered[i],
              onTap: () {
                setState(() => _selected = filtered[i]);
                _openDetails(filtered[i]);
              },
            ),
            if (i != filtered.length - 1) const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// State Tax Agency – Details
// ---------------------------------------------------------------------------
class StateAgencyDetailsScreen extends StatelessWidget {
  final String state;

  const StateAgencyDetailsScreen({super.key, this.state = 'California'});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: '$state Tax Agency',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$state Department of Revenue',
                  style: uiText(
                    size: 18,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'File your state return, check refunds and find local assistance.',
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
          const SizedBox(height: 16),
          ServiceActionTile(
            icon: Icons.language_rounded,
            title: 'Official Website',
            subtitle: 'File and pay online',
            trailing: 'Open',
            onTap: () =>
                showInfoSnack(context, 'Opening $state tax website…'),
          ),
          const SizedBox(height: 12),
          ServiceActionTile(
            icon: Icons.phone_in_talk_outlined,
            title: 'Contact Center',
            subtitle: 'Mon–Fri, 8am–5pm local time',
            trailing: 'Call',
            onTap: () =>
                showInfoSnack(context, 'Calling the $state contact center…'),
          ),
          const SizedBox(height: 12),
          ServiceActionTile(
            icon: Icons.receipt_long_outlined,
            title: 'State Forms',
            subtitle: 'Download $state tax forms',
            trailing: 'View',
            onTap: () =>
                showInfoSnack(context, 'Opening $state tax forms…'),
          ),
          const SizedBox(height: 18),
          const ServiceInfoGrid(items: [
            ('Filing deadline', 'Apr 15'),
            ('Refund time', '4–6 weeks'),
            ('Online filing', 'Available'),
          ]),
        ],
      ),
    );
  }
}
