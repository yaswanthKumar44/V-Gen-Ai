import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';

class BrandKitScreen extends StatelessWidget {
  const BrandKitScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Brand Kit'), backgroundColor: AppColors.background),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.lg),
        children: [
          Text('Your Brand Identity', style: GoogleFonts.inter(
              fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
          const SizedBox(height: AppSizes.lg),
          Container(height: 100, decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSizes.radiusCard),
              border: Border.all(color: AppColors.outlineVariant, style: BorderStyle.solid)),
              child: const Center(child: Text('Logo Upload Area\n(tap to upload)',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.outline, fontSize: 13)))),
          const SizedBox(height: AppSizes.md),
          Text('Brand Colors', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600,
              color: AppColors.onSurface)),
          const SizedBox(height: AppSizes.sm),
          Row(children: [AppColors.primaryContainer, AppColors.secondaryContainer,
            AppColors.tertiary, Colors.white, Colors.black].map((c) =>
              Container(margin: const EdgeInsets.only(right: 10), width: 36, height: 36,
                  decoration: BoxDecoration(color: c, shape: BoxShape.circle,
                      border: Border.all(color: AppColors.outlineVariant)))).toList()),
          const SizedBox(height: AppSizes.md),
          Text('Brand Font', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600,
              color: AppColors.onSurface)),
          const SizedBox(height: AppSizes.sm),
          Container(padding: const EdgeInsets.all(AppSizes.md),
              decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                  border: Border.all(color: AppColors.outlineVariant)),
              child: Row(children: [
                Text('Inter', style: GoogleFonts.inter(fontSize: 16, color: AppColors.onSurface)),
                const Spacer(),
                const Icon(Icons.chevron_right_rounded, color: AppColors.outline),
              ])),
        ],
      ),
    );
  }
}
