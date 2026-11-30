import 'package:flutter/material.dart';

import '../../widgets/ui_kit.dart';

class RenameDocumentScreen extends StatefulWidget {
  const RenameDocumentScreen({super.key});

  @override
  State<RenameDocumentScreen> createState() => _RenameDocumentScreenState();
}

class _RenameDocumentScreenState extends State<RenameDocumentScreen> {
  final _controller = TextEditingController(text: 'W-2 2024');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Rename Document',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Document name',
            style: uiText(
              size: 13,
              weight: FontWeight.w600,
              color: const Color(0xFF374151),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: TextField(
              controller: _controller,
              style: uiText(size: 15, color: const Color(0xFF111827)),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Save',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
