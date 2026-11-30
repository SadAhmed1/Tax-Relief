import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/ui_kit.dart';

class NearbyOfficesScreen extends StatefulWidget {
  const NearbyOfficesScreen({super.key});

  @override
  State<NearbyOfficesScreen> createState() => _NearbyOfficesScreenState();
}

class _NearbyOfficesScreenState extends State<NearbyOfficesScreen> {
  int _selected = 0;

  static const _offices = [
    ('Downtown Taxpayer Center', '1.2 mi · 401 W Main St', true),
    ('Northside IRS Office', '3.8 mi · 2200 N Oak Ave', true),
    ('East County Assistance', '6.1 mi · 88 Commerce Way', false),
    ('Southgate Tax Office', '9.4 mi · 540 Southgate Blvd', false),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Nearby Offices',
      action: IconButton(
        onPressed: () =>
            showInfoSnack(context, 'Using your current location…'),
        icon: const Icon(Icons.my_location_rounded,
            color: AppColors.primary, size: 22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(Icons.location_on_rounded,
                    size: 18, color: Color(0xFFB45309)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Location access helps us show offices closest to you.',
                    style: uiText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: const Color(0xFFB45309),
                      height: 18 / 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < _offices.length; i++) ...[
            SelectRow(
              title: _offices[i].$1,
              subtitle: _offices[i].$2,
              selected: _selected == i,
              onTap: () => setState(() => _selected = i),
            ),
            if (i != _offices.length - 1) const SizedBox(height: 10),
          ],
          const SizedBox(height: 18),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const IconTile(icon: Icons.directions_rounded),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Open selected office in Maps',
                    style: uiText(
                      size: 14.5,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded,
                    size: 22, color: Color(0xFF9CA3AF)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
