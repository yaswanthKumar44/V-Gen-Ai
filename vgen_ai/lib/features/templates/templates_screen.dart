import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class TemplatesScreen extends StatefulWidget {
  const TemplatesScreen({super.key});
  @override
  State<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends State<TemplatesScreen> {
  String _filter = 'All';
  static const _filters = ['All', 'Trending', 'Wedding', 'Business', 'Creator', 'Student'];

  static final _templates = [
    _Template('Neon Pulse Matrix', 87, true, false, AppColors.primaryContainer, 'Trending', 'assets/images/neon.jpg'),
    _Template('Synthwave Dream', 72, true, true, AppColors.secondaryContainer, 'Trending', 'assets/images/neon.jpg'),
    _Template('Wedding Glow Reel', 91, false, false, Colors.pink, 'Wedding', 'assets/images/wedding.jpg'),
    _Template('Business Pitch 60s', 65, false, true, AppColors.tertiary, 'Business', 'assets/images/office.jpg'),
    _Template('Creator Vlog Pack', 78, true, false, AppColors.primaryContainer, 'Creator', 'assets/images/studio.jpg'),
    _Template('Student Life Reels', 55, false, false, Colors.amber, 'Student', 'assets/images/office.jpg'),
    _Template('Studio Master Pro', 85, true, false, AppColors.secondary, 'Creator', 'assets/images/studio.jpg'),
    _Template('Nature Explorer', 92, true, false, AppColors.green, 'Creator', 'assets/images/nature.jpg'),
    _Template('Office Daily Vlog', 74, false, false, AppColors.tertiary, 'Business', 'assets/images/office.jpg'),
    _Template('Alpine Adventure', 88, false, true, AppColors.primary, 'Creator', 'assets/images/nature.jpg'),
    _Template('Tokyo Night Walk', 95, true, true, AppColors.secondary, 'Trending', 'assets/images/travel.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredTemplates = _filter == 'All' 
        ? _templates 
        : _templates.where((t) => t.category == _filter).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Templates', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.sm),
            child: TextField(
              style: const TextStyle(color: AppColors.onSurface),
              decoration: InputDecoration(
                hintText: 'Search templates...',
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.outline),
                filled: true,
                fillColor: AppColors.surfaceContainerHigh,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                  borderSide: const BorderSide(color: AppColors.outlineVariant),
                ),
              ),
            ),
          ),

          // Filter chips
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
              itemBuilder: (ctx, i) {
                final f = _filters[i];
                final selected = _filter == f;
                return GestureDetector(
                  onTap: () => setState(() => _filter = f),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.md, vertical: AppSizes.sm),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primaryContainer.withOpacity(0.2)
                          : AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                      border: Border.all(
                        color: selected
                            ? AppColors.primaryContainer
                            : AppColors.outlineVariant,
                      ),
                    ),
                    child: Text(
                      f,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: selected ? AppColors.primary : AppColors.outline,
                        fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: AppSizes.sm),

          // Grid
          Expanded(
            child: filteredTemplates.isEmpty 
              ? Center(
                  child: Text('No templates found for $_filter.',
                    style: GoogleFonts.inter(color: AppColors.onSurfaceVariant)))
              : GridView.builder(
              padding: const EdgeInsets.all(AppSizes.md),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSizes.md,
                mainAxisSpacing: AppSizes.md,
                childAspectRatio: 0.62,
              ),
              itemCount: filteredTemplates.length,
              itemBuilder: (ctx, i) => _TemplateCard(
                template: filteredTemplates[i],
                onUse: () => context.push('/editor'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Template {
  final String name;
  final int viralScore;
  final bool trending;
  final bool premium;
  final Color accent;
  final String category;
  final String imageUrl;
  _Template(this.name, this.viralScore, this.trending, this.premium, this.accent, this.category, this.imageUrl);
}

class _TemplateCard extends StatelessWidget {
  final _Template template;
  final VoidCallback onUse;
  const _TemplateCard({required this.template, required this.onUse});

  Color get _scoreColor {
    if (template.viralScore >= 70) return AppColors.green;
    if (template.viralScore >= 50) return Colors.amber;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppSizes.radiusCard)),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    template.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: template.accent.withOpacity(0.3),
                      child: const Icon(Icons.image_not_supported, color: AppColors.outline),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.background.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                  // Play Icon Overlay
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
                    ),
                  ),
                  // Trending badge
                  if (template.trending)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text('🔥 Trending',
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                  // Premium lock
                  if (template.premium)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryContainer.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.lock_rounded,
                            size: 14, color: Colors.white),
                      ),
                    ),
                  // Viral score
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: _scoreColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: _scoreColor.withOpacity(0.5)),
                      ),
                      child: Text(
                        '🔥 ${template.viralScore}% Viral',
                        style: TextStyle(
                            fontSize: 10,
                            color: _scoreColor,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Info
          Padding(
            padding: const EdgeInsets.all(AppSizes.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  template.name,
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSizes.sm),
                GradientButton(
                  label: 'Use Template',
                  onTap: onUse,
                  height: 32,
                  fontSize: 12,
                  width: double.infinity,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
