import 'package:flutter/material.dart';

import '../../widgets/ui_kit.dart';
import 'components/tax_service_tiles.dart';

class IrsFormsScreen extends StatefulWidget {
  const IrsFormsScreen({super.key});

  @override
  State<IrsFormsScreen> createState() => _IrsFormsScreenState();
}

class _IrsFormsScreenState extends State<IrsFormsScreen> {
  int _filter = 0;
  static const _filters = ['Popular', 'Income', 'Deductions', 'Business'];

  static const _forms = [
    ('Form W-2', 'Wage and Tax Statement', '2 pages'),
    ('Form 1040', 'U.S. Individual Income Tax Return', '12 pages'),
    ('Schedule C', 'Profit or Loss from Business', '4 pages'),
    ('Form 1099-INT', 'Interest Income', '1 page'),
    ('Form 1098', 'Mortgage Interest Statement', '2 pages'),
    ('Form 8863', 'Education Credits', '3 pages'),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'IRS Forms',
      scrollable: false,
      contentPadding: const EdgeInsets.fromLTRB(0, 0, 0, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: ServiceChips(
              labels: _filters,
              selected: _filter,
              onSelected: (i) => setState(() => _filter = i),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemCount: _forms.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final f = _forms[index];
                return AppCard(
                  padding: const EdgeInsets.all(14),
                  onTap: () => Navigator.of(context).pushNamed(
                    '/irs-form-details',
                    arguments: f.$1,
                  ),
                  child: Row(
                    children: [
                      const IconTile(
                        icon: Icons.description_outlined,
                        size: 44,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              f.$1,
                              style: uiText(
                                size: 14.5,
                                weight: FontWeight.w700,
                                color: const Color(0xFF111827),
                              ),
                            ),
                            Text(
                              f.$2,
                              style: uiText(
                                size: 12,
                                weight: FontWeight.w400,
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        f.$3,
                        style: uiText(
                          size: 11,
                          weight: FontWeight.w400,
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.chevron_right_rounded,
                          size: 20, color: Color(0xFF9CA3AF)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
