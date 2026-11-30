import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class DocumentCategoriesScreen extends StatefulWidget {
  const DocumentCategoriesScreen({super.key});

  @override
  State<DocumentCategoriesScreen> createState() =>
      _DocumentCategoriesScreenState();
}

class _DocumentCategoriesScreenState extends State<DocumentCategoriesScreen> {
  static const _categories = [
    (Icons.picture_as_pdf_outlined, 'Tax Forms', 'W-2, 1040, 1099 and more', '12'),
    (Icons.receipt_long_outlined, 'Receipts', 'Expenses and write-offs', '24'),
    (Icons.badge_outlined, 'Identity', 'ID, passport and licenses', '3'),
    (Icons.description_outlined, 'Other', 'Everything else', '6'),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Categories',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < _categories.length; i++) ...[
            AppCard(
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.pdfs),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  IconTile(icon: _categories[i].$1, size: 48),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _categories[i].$2,
                          style: uiText(
                            size: 15,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827),
                          ),
                        ),
                        Text(
                          _categories[i].$3,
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
                    _categories[i].$4,
                    style: uiText(
                      size: 12,
                      weight: FontWeight.w600,
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.chevron_right_rounded,
                      size: 20, color: Color(0xFF9CA3AF)),
                ],
              ),
            ),
            if (i != _categories.length - 1) const SizedBox(height: 10),
          ],
          const SizedBox(height: 20),
          Center(
            child: Text(
              'Documents are encrypted and only visible to you.',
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
