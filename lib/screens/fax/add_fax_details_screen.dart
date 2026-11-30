import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class AddFaxDetailsScreen extends StatefulWidget {
  const AddFaxDetailsScreen({super.key});

  @override
  State<AddFaxDetailsScreen> createState() => _AddFaxDetailsScreenState();
}

class _AddFaxDetailsScreenState extends State<AddFaxDetailsScreen> {
  final _name = TextEditingController();
  final _number = TextEditingController();
  final _subject = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _number.dispose();
    _subject.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Add Details',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Field(label: 'Recipient name', controller: _name, hint: 'e.g. IRS'),
          const SizedBox(height: 14),
          _Field(
            label: 'Fax number',
            controller: _number,
            hint: '+1 (555) 000-0000',
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 14),
          _Field(
            label: 'Subject',
            controller: _subject,
            hint: 'What is this fax about?',
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Send Fax',
              onPressed: () => Navigator.of(context)
                  .pushNamed(AppRoutes.sendingFax),
            ),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;

  const _Field({
    required this.label,
    required this.controller,
    required this.hint,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: uiText(
            size: 13,
            weight: FontWeight.w600,
            color: const Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: uiText(size: 15, color: const Color(0xFF111827)),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
              hintText: hint,
              hintStyle: uiText(size: 14, color: const Color(0xFF9CA3AF)),
            ),
          ),
        ),
      ],
    );
  }
}
