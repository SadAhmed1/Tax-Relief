import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/ui_kit.dart';

class DownloadDataScreen extends StatefulWidget {
  const DownloadDataScreen({super.key});

  @override
  State<DownloadDataScreen> createState() => _DownloadDataScreenState();
}

class _DownloadDataScreenState extends State<DownloadDataScreen> {
  bool _documents = true;
  bool _chats = true;
  bool _profile = true;

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Download My Data',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select what to include',
            style: uiText(
              size: 14,
              weight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          _SwitchTile(
            title: 'Documents',
            subtitle: 'Uploaded PDFs and images',
            value: _documents,
            onChanged: (v) => setState(() => _documents = v),
          ),
          const SizedBox(height: 10),
          _SwitchTile(
            title: 'Chat history',
            subtitle: 'All AI conversations',
            value: _chats,
            onChanged: (v) => setState(() => _chats = v),
          ),
          const SizedBox(height: 10),
          _SwitchTile(
            title: 'Profile & settings',
            subtitle: 'Account details and preferences',
            value: _profile,
            onChanged: (v) => setState(() => _profile = v),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Request Download',
              onPressed: () => showInfoSnack(context,
                  'We’ll email you a secure link when your data is ready.'),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'We’ll email you a secure link when it’s ready.',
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

class _SwitchTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: uiText(
                    size: 14.5,
                    weight: FontWeight.w600,
                    color: const Color(0xFF111827),
                  ),
                ),
                Text(
                  subtitle,
                  style: uiText(
                    size: 12,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
