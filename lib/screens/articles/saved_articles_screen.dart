import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class SavedArticlesScreen extends StatefulWidget {
  final bool empty;

  const SavedArticlesScreen({super.key, this.empty = false});

  @override
  State<SavedArticlesScreen> createState() => _SavedArticlesScreenState();
}

class _SavedArticlesScreenState extends State<SavedArticlesScreen> {
  late List<(String, String, String)> _saved;

  @override
  void initState() {
    super.initState();
    _saved = widget.empty
        ? []
        : [
            (
              'Understanding Tax Brackets',
              'A simple guide to how brackets work',
              '5 min read'
            ),
            (
              'Maximize Your Deductions',
              'Write-offs you may be missing',
              '7 min read'
            ),
            (
              'Self-Employed Tax Guide',
              'For freelancers and gig workers',
              '9 min read'
            ),
          ];
  }

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Saved Articles',
      child: _saved.isEmpty
          ? const EmptyState(
              icon: Icons.bookmark_border_rounded,
              title: 'Nothing saved yet',
              message:
                  'Tap the bookmark icon on any article to save it for later.',
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < _saved.length; i++) ...[
                  AppCard(
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRoutes.articleDetails,
                      arguments: _saved[i].$1,
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const IconTile(
                          icon: Icons.article_outlined,
                          size: 52,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _saved[i].$1,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: uiText(
                                  size: 14.5,
                                  weight: FontWeight.w700,
                                  color: const Color(0xFF111827),
                                ),
                              ),
                              Text(
                                _saved[i].$2,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: uiText(
                                  size: 12,
                                  weight: FontWeight.w400,
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _saved[i].$3,
                                style: uiText(
                                  size: 11,
                                  weight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              setState(() => _saved.removeAt(i)),
                          icon: const Icon(Icons.bookmark_rounded,
                              size: 22, color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                  if (i != _saved.length - 1) const SizedBox(height: 10),
                ],
              ],
            ),
    );
  }
}
