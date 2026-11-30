import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final String title;
  final String readTime;

  const ArticleDetailsScreen({
    super.key,
    this.title = 'Understanding Tax Brackets',
    this.readTime = '5 min read',
  });

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Article',
      action: IconButton(
        onPressed: () => showInfoSnack(context, 'Saved to your articles.'),
        icon: const Icon(Icons.bookmark_border_rounded,
            color: AppColors.primary, size: 24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F7FA),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Text(
                    'Tax Tips',
                    style: uiText(
                      size: 11,
                      weight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: uiText(
                    size: 22,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                    height: 29 / 22,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  readTime,
                  style: uiText(
                    size: 12,
                    weight: FontWeight.w500,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How tax brackets actually work',
                  style: uiText(
                    size: 16,
                    weight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'The U.S. uses a progressive tax system, which means your income is split into portions and each portion is taxed at a different rate. Being in a higher bracket does not mean all of your income is taxed at that rate — only the income above each threshold.',
                  style: uiText(
                    size: 13.5,
                    weight: FontWeight.w400,
                    color: const Color(0xFF4B5563),
                    height: 22 / 13.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '2024 brackets at a glance',
                  style: uiText(
                    size: 16,
                    weight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 10),
                for (final b in [
                  ('10%', '\$0 – \$11,600'),
                  ('12%', '\$11,601 – \$47,150'),
                  ('22%', '\$47,151 – \$100,525'),
                  ('24%', '\$100,526 – \$191,950'),
                ])
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Container(
                          width: 58,
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE0F7FA),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            b.$1,
                            style: uiText(
                              size: 12,
                              weight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            b.$2,
                            style: uiText(
                              size: 13.5,
                              weight: FontWeight.w500,
                              color: const Color(0xFF374151),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                Text(
                  'This article is general information only and is not tax advice. Talk to a qualified professional about your situation.',
                  style: uiText(
                    size: 11.5,
                    weight: FontWeight.w400,
                    color: const Color(0xFF9CA3AF),
                    height: 18 / 11.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Ask AI about this',
              onPressed: () => Navigator.of(context).pushNamed(AppRoutes.aiChat),
            ),
          ),
        ],
      ),
    );
  }
}
