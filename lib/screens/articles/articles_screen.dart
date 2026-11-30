import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/article_tile.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  int _filterIndex = 0;
  static const _filters = ['All', 'Tax Tips', 'Updates', 'Guides'];

  static const _articles = [
    ('Understanding Tax Brackets', 'A simple guide to how brackets work', '5 min read'),
    ('Maximize Your Deductions', 'Write-offs you may be missing', '7 min read'),
    ('Filing Deadline Checklist', 'Everything you need before April 15', '4 min read'),
    ('Self-Employed Tax Guide', 'For freelancers and gig workers', '9 min read'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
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
                      'Articles',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const Spacer(),
                    AiCircleButton(
                      icon: Icons.bookmark_border_rounded,
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.savedArticles),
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
                  itemCount: _articles.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final a = _articles[index];
                    return GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.articleDetails,
                        arguments: a.$1,
                      ),
                      child: ArticleTile(
                        title: a.$1,
                        subtitle: a.$2,
                        readTime: a.$3,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
