import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class FaxHistoryScreen extends StatefulWidget {
  final bool empty;

  const FaxHistoryScreen({super.key, this.empty = false});

  @override
  State<FaxHistoryScreen> createState() => _FaxHistoryScreenState();
}

class _FaxHistoryScreenState extends State<FaxHistoryScreen> {
  late List<(String, String, String, bool)> _faxes;

  @override
  void initState() {
    super.initState();
    _faxes = widget.empty
        ? []
        : [
            ('IRS – Form 1040', '+1 (800) 829-1040', 'Sent · Feb 24', true),
            ('State Office', '+1 (916) 845-6500', 'Failed · Feb 18', false),
            ('Bank – Verification', '+1 (555) 013-4477', 'Sent · Feb 10', true),
          ];
  }

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Fax History',
      action: IconButton(
        onPressed: () =>
            Navigator.of(context).pushNamed(AppRoutes.sendFax),
        icon: const Icon(Icons.add_rounded, color: AppColors.primary, size: 24),
      ),
      child: _faxes.isEmpty
          ? const EmptyState(
              icon: Icons.print_outlined,
              title: 'No faxes yet',
              message: 'Your sent and received faxes will appear here.',
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < _faxes.length; i++) ...[
                  AppCard(
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.faxDetails),
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        IconTile(
                          icon: _faxes[i].$4
                              ? Icons.check_circle_outline_rounded
                              : Icons.error_outline_rounded,
                          size: 44,
                          background: _faxes[i].$4
                              ? const Color(0xFFE7F8F0)
                              : const Color(0xFFFEF2F2),
                          iconColor: _faxes[i].$4
                              ? const Color(0xFF10B981)
                              : const Color(0xFFDC2626),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _faxes[i].$1,
                                style: uiText(
                                  size: 14,
                                  weight: FontWeight.w700,
                                  color: const Color(0xFF111827),
                                ),
                              ),
                              Text(
                                _faxes[i].$2,
                                style: uiText(
                                  size: 11.5,
                                  weight: FontWeight.w400,
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          _faxes[i].$3,
                          style: uiText(
                            size: 11,
                            weight: FontWeight.w500,
                            color: _faxes[i].$4
                                ? const Color(0xFF10B981)
                                : const Color(0xFFDC2626),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (i != _faxes.length - 1) const SizedBox(height: 10),
                ],
              ],
            ),
    );
  }
}
