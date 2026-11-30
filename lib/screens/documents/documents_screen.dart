import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/doc_tile.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  int _navIndex = 3;
  int _filterIndex = 0;

  static const _filters = ['All', 'PDFs', 'Forms', 'Receipts'];

  static const _docs = [
    ('W-2 2024.pdf', 'Tax form', '2.1 MB', Icons.picture_as_pdf_outlined),
    ('1099-INT.pdf', 'Tax form', '1.4 MB', Icons.picture_as_pdf_outlined),
    ('Receipts Q4.pdf', 'Receipt', '890 KB', Icons.receipt_long_outlined),
    ('ID Proof.jpg', 'Identity', '320 KB', Icons.image_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    CircularBackButton(
                      backgroundColor: Colors.white.withValues(alpha: 0.75),
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Documents',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const Spacer(),
                    AiCircleButton(
                      icon: Icons.folder_copy_outlined,
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.categories),
                    ),
                    const SizedBox(width: 8),
                    AiCircleButton(
                      icon: Icons.add_rounded,
                      background: AppColors.primary,
                      iconColor: Colors.white,
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.uploadDocument),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  itemCount: _filters.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final selected = index == _filterIndex;
                    return GestureDetector(
                      onTap: () => setState(() => _filterIndex = index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFF1E1F24)
                              : Colors.white.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          _filters[index],
                          style: pjs(
                            size: 13,
                            weight: selected ? FontWeight.w600 : FontWeight.w400,
                            color: selected
                                ? Colors.white
                                : const Color(0xFF374151),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                  itemCount: _docs.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final d = _docs[index];
                    return DocTile(
                      name: d.$1,
                      type: d.$2,
                      size: d.$3,
                      icon: d.$4,
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.pdfEditor),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).pushReplacementNamed(AppRoutes.home);
            return;
          }
          if (index == 1) {
            Navigator.of(context).pushNamed(AppRoutes.taxServices);
            return;
          }
          if (index == 2) {
            Navigator.of(context).pushNamed(AppRoutes.aiChat);
            return;
          }
          setState(() => _navIndex = index);
        },
      ),
    );
  }
}
