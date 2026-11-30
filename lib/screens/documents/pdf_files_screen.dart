import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class PdfFilesScreen extends StatelessWidget {
  const PdfFilesScreen({super.key});

  static const _files = [
    ('W-2 2024.pdf', '2.1 MB · Jan 12'),
    ('1099-INT.pdf', '1.4 MB · Feb 03'),
    ('Receipts Q4.pdf', '890 KB · Feb 20'),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'PDFs',
      action: IconButton(
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.uploadDocument),
        icon: const Icon(Icons.add_rounded, color: AppColors.primary, size: 24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < _files.length; i++) ...[
            AppCard(
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.pdfEditor),
              padding: const EdgeInsets.all(14),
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
                          _files[i].$1,
                          style: uiText(
                            size: 14,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827),
                          ),
                        ),
                        Text(
                          _files[i].$2,
                          style: uiText(
                            size: 11.5,
                            weight: FontWeight.w400,
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _MenuButton(
                    onRename: () => Navigator.of(context)
                        .pushNamed(AppRoutes.renameDocument),
                    onDelete: () => _confirmDelete(context, _files[i].$1),
                  ),
                ],
              ),
            ),
            if (i != _files.length - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, String name) async {
    await showConfirmDialog(
      context,
      title: 'Delete document?',
      message: '“$name” will be permanently removed. This can’t be undone.',
      confirmLabel: 'Delete',
      icon: Icons.delete_outline_rounded,
    );
  }
}

class _MenuButton extends StatelessWidget {
  final VoidCallback? onRename;
  final VoidCallback? onDelete;

  const _MenuButton({this.onRename, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert_rounded,
          size: 20, color: Color(0xFF9CA3AF)),
      onSelected: (v) {
        if (v == 'rename') onRename?.call();
        if (v == 'delete') onDelete?.call();
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'rename', child: Text('Rename')),
        PopupMenuItem(value: 'delete', child: Text('Delete')),
      ],
    );
  }
}
