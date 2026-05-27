import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';

class TrendingScreen extends StatelessWidget {
  const TrendingScreen({super.key});

  static const _topics = [
    _Topic('🤖 AI Tools 2025', 'Technology'),
    _Topic('💒 Wedding Season Reels', 'Wedding'),
    _Topic('📱 Telugu Creator Tips', 'Regional'),
    _Topic('💼 Business Tips 60sec', 'Business'),
    _Topic('🎵 Bollywood Dance Trends', 'Entertainment'),
    _Topic('📦 Tech Unboxing 2025', 'Technology'),
  ];

  static const _hashtags = [
    '#ViralReels', '#TeluguCreator', '#AIVideo', '#Trending',
    '#SmallBusiness', '#Wedding2025', '#ContentCreator', '#Reels',
    '#IndianCreator', '#YouTubeShorts',
  ];

  static const _prompts = [
    'Create a 30-second reel about AI tools for small businesses',
    'Top 5 wedding trends in 2025 — quick cuts with trending audio',
    '3 hacks for going viral on Instagram this week',
    'How to edit cinematic videos on your phone in 10 minutes',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('📈 What\'s Trending',
              style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(width: AppSizes.sm),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(8)),
              child: Text('May 2025', style: GoogleFonts.inter(
                  fontSize: 11, color: AppColors.outline))),
        ]),
        backgroundColor: AppColors.background,
        actions: [
          IconButton(icon: const Icon(Icons.refresh_rounded, color: AppColors.primary), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('🔥 Trending Topics'),
            const SizedBox(height: AppSizes.md),
            ..._topics.map((t) => _TopicCard(topic: t)),

            const SizedBox(height: AppSizes.xl),
            _sectionTitle('# Trending Hashtags'),
            const SizedBox(height: AppSizes.md),
            Wrap(spacing: AppSizes.sm, runSpacing: AppSizes.sm,
                children: _hashtags.map((tag) => _HashtagChip(tag: tag)).toList()),

            const SizedBox(height: AppSizes.xl),
            _sectionTitle('💡 Content Ideas For You'),
            const SizedBox(height: AppSizes.md),
            ..._prompts.map((p) => _PromptCard(prompt: p)),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String t) => Text(t, style: GoogleFonts.inter(
      fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.onSurface));
}

class _Topic { final String title, category;
  const _Topic(this.title, this.category); }

class _TopicCard extends StatelessWidget {
  final _Topic topic;
  const _TopicCard({required this.topic});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: AppSizes.sm),
    padding: const EdgeInsets.all(AppSizes.md),
    decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant)),
    child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(topic.title, style: GoogleFonts.inter(fontSize: 14,
            fontWeight: FontWeight.w600, color: AppColors.onSurface)),
        const SizedBox(height: 4),
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: AppColors.primaryContainer.withOpacity(0.15),
                borderRadius: BorderRadius.circular(6)),
            child: Text(topic.category, style: const TextStyle(fontSize: 11, color: AppColors.primary))),
      ])),
      TextButton(onPressed: () => context.push('/editor'),
          child: const Text('Use in Video', style: TextStyle(color: AppColors.primaryContainer, fontSize: 12))),
    ]),
  );
}

class _HashtagChip extends StatelessWidget {
  final String tag;
  const _HashtagChip({required this.tag});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () {
      Clipboard.setData(ClipboardData(text: tag));
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$tag copied!'),
              backgroundColor: AppColors.surfaceContainerHigh,
              duration: const Duration(seconds: 1)));
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: AppColors.primaryContainer.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppSizes.radiusChip),
          border: Border.all(color: AppColors.primaryContainer.withOpacity(0.3))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(tag, style: GoogleFonts.inter(fontSize: 12, color: AppColors.primary)),
        const SizedBox(width: 4),
        const Icon(Icons.copy_rounded, size: 12, color: AppColors.outline),
      ]),
    ),
  );
}

class _PromptCard extends StatelessWidget {
  final String prompt;
  const _PromptCard({required this.prompt});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: AppSizes.sm),
    padding: const EdgeInsets.all(AppSizes.md),
    decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant)),
    child: Row(children: [
      Expanded(child: Text('"$prompt"',
          style: GoogleFonts.inter(fontSize: 13, color: AppColors.onSurfaceVariant,
              fontStyle: FontStyle.italic))),
      TextButton(onPressed: () => Clipboard.setData(ClipboardData(text: prompt)),
          child: const Text('Copy', style: TextStyle(color: AppColors.primaryContainer, fontSize: 12))),
    ]),
  );
}
