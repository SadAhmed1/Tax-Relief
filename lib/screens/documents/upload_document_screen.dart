import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/ui_kit.dart';

class UploadDocumentScreen extends StatefulWidget {
  const UploadDocumentScreen({super.key});

  @override
  State<UploadDocumentScreen> createState() => _UploadDocumentScreenState();
}

class _UploadDocumentScreenState extends State<UploadDocumentScreen> {
  String _category = 'Tax Forms';
  static const _categories = ['Tax Forms', 'Receipts', 'Identity', 'Other'];

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Upload Document',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => showInfoSnack(
                context, 'Choose a PDF or image from your device.'),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 36),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                children: [
                  const IconTile(
                    icon: Icons.cloud_upload_outlined,
                    size: 64,
                    radius: 20,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Tap to choose a file',
                    style: uiText(
                      size: 15,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'PDF, JPG or PNG up to 25 MB',
                    style: uiText(
                      size: 12,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Choose a category',
            style: uiText(
              size: 14,
              weight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          for (final c in _categories)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SelectRow(
                title: c,
                selected: _category == c,
                onTap: () => setState(() => _category = c),
              ),
            ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Upload',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
