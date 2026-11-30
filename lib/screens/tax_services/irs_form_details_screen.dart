import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';
import 'components/tax_service_tiles.dart';


// ---------------------------------------------------------------------------
// IRS Form – Details
// ---------------------------------------------------------------------------
class IrsFormDetailsScreen extends StatelessWidget {
  final String formName;

  const IrsFormDetailsScreen({super.key, this.formName = 'Form W-2'});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: formName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const IconTile(icon: Icons.description_outlined, size: 54),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        '$formName – 2024',
                        style: uiText(
                          size: 17,
                          weight: FontWeight.w800,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Official IRS form for the 2024 tax year. Fill it online, save it to your documents, or print it to file by mail.',
                  style: uiText(
                    size: 13,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 20 / 13,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    text: 'Open in PDF Editor',
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.pdfEditor),
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () =>
                      showInfoSnack(context, 'Downloading $formName…'),
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F7FA),
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Text(
                      'Download PDF',
                      style: uiText(
                        size: 14.5,
                        weight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const ServiceInfoGrid(items: [
            ('Pages', '2'),
            ('Last updated', 'Dec 2024'),
            ('Format', 'Fillable PDF'),
          ]),
        ],
      ),
    );
  }
}
