import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';

class AiToolsPanelScreen extends StatelessWidget {
  const AiToolsPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('AI Tools Panel', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(AppSizes.lg),
        crossAxisCount: 2,
        crossAxisSpacing: AppSizes.md,
        mainAxisSpacing: AppSizes.md,
        children: [
          _ToolCard('Virtual Production', '✨', '/virtual-production'),
          _ToolCard('Auto Captions', '📝', '/captions'),
          _ToolCard('Segmentation', '✂️', '/segmentation'),
          _ToolCard('Viral Predictor', '🚀', '/viral'),
          _ToolCard('Telugu Keyboard', '🔠', '/fonts'),
        ],
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final String title, icon, route;
  const _ToolCard(this.title, this.icon, this.route);

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => context.push(route),
    child: Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 40)),
          const SizedBox(height: AppSizes.md),
          Text(title, style: GoogleFonts.inter(fontSize: 14, color: AppColors.onSurface)),
        ],
      ),
    ),
  );
}
