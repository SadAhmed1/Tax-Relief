import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class SelectDocumentScreen extends StatefulWidget {
  const SelectDocumentScreen({super.key});

  @override
  State<SelectDocumentScreen> createState() => _SelectDocumentScreenState();
}

class _SelectDocumentScreenState extends State<SelectDocumentScreen> {
  String? _selected;

  static const _docs = [
    ('W-2 2024.pdf', '2.1 MB'),
    ('1099-INT.pdf', '1.4 MB'),
    ('Receipts Q4.pdf', '890 KB'),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Select Document',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < _docs.length; i++) ...[
            GestureDetector(
              onTap: () => setState(() => _selected = _docs[i].$1),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _selected == _docs[i].$1
                      ? const Color(0xFFE0F7FA)
                      : Colors.white.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _selected == _docs[i].$1
                        ? AppColors.primary
                        : const Color(0xFFE5E7EB),
                  ),
                ),
                child: Row(
                  children: [
                    const IconTile(
                      icon: Icons.picture_as_pdf_outlined,
                      size: 44,
                      background: Color(0xFFFFF1F2),
                      iconColor: Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _docs[i].$1,
                            style: uiText(
                              size: 14,
                              weight: FontWeight.w700,
                              color: const Color(0xFF111827),
                            ),
                          ),
                          Text(
                            _docs[i].$2,
                            style: uiText(
                              size: 11.5,
                              weight: FontWeight.w400,
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      _selected == _docs[i].$1
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: _selected == _docs[i].$1
                          ? AppColors.primary
                          : const Color(0xFF9CA3AF),
                    ),
                  ],
                ),
              ),
            ),
            if (i != _docs.length - 1) const SizedBox(height: 10),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Continue',
              onPressed: _selected == null
                  ? null
                  : () => Navigator.of(context)
                      .pushNamed(AppRoutes.previewFax),
            ),
          ),
        ],
      ),
    );
  }
}
