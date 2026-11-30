import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class DataPrivacyScreen extends StatelessWidget {
  const DataPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Data & Privacy',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const IconTile(icon: Icons.lock_outline_rounded, size: 44),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Your data is protected',
                        style: uiText(
                          size: 14.5,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'We encrypt your documents and never sell your data. You can download or delete everything at any time.',
                  style: uiText(
                    size: 12.5,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 19 / 12.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _NavTile(
            icon: Icons.download_outlined,
            title: 'Download My Data',
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.downloadData),
          ),
          const SizedBox(height: 10),
          _NavTile(
            icon: Icons.description_outlined,
            title: 'Privacy Policy',
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.privacy),
          ),
          const SizedBox(height: 10),
          _NavTile(
            icon: Icons.delete_outline_rounded,
            title: 'Delete Account',
            destructive: true,
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.deleteAccount),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool destructive;
  final VoidCallback? onTap;

  const _NavTile({
    required this.icon,
    required this.title,
    this.destructive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        destructive ? const Color(0xFFEF4444) : const Color(0xFF111827);
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: uiText(
                size: 14.5,
                weight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
          const Icon(Icons.chevron_right_rounded,
              size: 20, color: Color(0xFF9CA3AF)),
        ],
      ),
    );
  }
}
