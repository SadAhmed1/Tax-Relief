import 'package:flutter/material.dart';

import '../../widgets/ui_kit.dart';

class PdfEditorScreen extends StatefulWidget {
  const PdfEditorScreen({super.key});

  @override
  State<PdfEditorScreen> createState() => _PdfEditorScreenState();
}

class _PdfEditorScreenState extends State<PdfEditorScreen> {
  int _tool = 0;
  static const _tools = [
    Icons.text_fields_rounded,
    Icons.draw_outlined,
    Icons.highlight_rounded,
    Icons.gesture_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2B2F36),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2B2F36),
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(
          'PDF Editor',
          style: uiText(size: 18, weight: FontWeight.w700, color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Done',
              style: uiText(
                size: 14,
                weight: FontWeight.w600,
                color: const Color(0xFF6EE7F9),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'FORM W-2',
                        style: uiText(
                          size: 18,
                          weight: FontWeight.w800,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      Text(
                        'Wage and Tax Statement 2024',
                        style: uiText(
                          size: 11,
                          weight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(height: 18),
                      for (var i = 0; i < 6; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            height: 14,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      const Spacer(),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: const Color(0xFF6EE7F9), width: 1.4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Your signature',
                            style: uiText(
                              size: 13,
                              weight: FontWeight.w600,
                              color: const Color(0xFF0891B2),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
              color: const Color(0xFF1F2329),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (var i = 0; i < _tools.length; i++)
                    GestureDetector(
                      onTap: () => setState(() => _tool = i),
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: _tool == i
                              ? const Color(0xFF6EE7F9)
                              : const Color(0xFF31363E),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          _tools[i],
                          size: 24,
                          color: _tool == i
                              ? const Color(0xFF0B3A46)
                              : const Color(0xFFCBD5E1),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
