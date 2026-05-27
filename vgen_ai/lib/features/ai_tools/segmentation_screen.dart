import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class SegmentationScreen extends StatefulWidget {
  const SegmentationScreen({super.key});
  @override
  State<SegmentationScreen> createState() => _SegmentationScreenState();
}

class _SegmentationScreenState extends State<SegmentationScreen> {
  double _sliderPos = 0.5;
  double _edgeSmooth = 60;
  bool _isHighQuality = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('✂️ Subject Segmentation',
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.background,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSizes.md),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('Quality', style: GoogleFonts.inter(
                  fontSize: 12, color: AppColors.secondary)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Compare slider
          GestureDetector(
            onHorizontalDragUpdate: (d) {
              final w = MediaQuery.of(context).size.width;
              setState(() => _sliderPos = (_sliderPos + d.delta.dx / w).clamp(0.05, 0.95));
            },
            child: Container(
              height: 240,
              margin: const EdgeInsets.all(AppSizes.md),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                child: Stack(
                  children: [
                    // Left: original
                    Positioned.fill(child: Container(
                      color: const Color(0xFF1A1A30),
                      child: const Center(child: Text('👤\nOriginal',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 14))),
                    )),
                    // Right: segmented
                    Positioned(
                      left: MediaQuery.of(context).size.width * _sliderPos,
                      top: 0, right: 0, bottom: 0,
                      child: Container(
                        color: AppColors.primaryContainer.withOpacity(0.15),
                        child: const Center(child: Text('✂️\nSegmented',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppColors.primary, fontSize: 14))),
                      ),
                    ),
                    // Divider
                    Positioned(
                      left: (MediaQuery.of(context).size.width - 32) * _sliderPos,
                      top: 0, bottom: 0,
                      child: Container(
                        width: 2,
                        color: Colors.white,
                        child: const Align(
                          alignment: Alignment.center,
                          child: CircleAvatar(radius: 12, backgroundColor: Colors.white,
                              child: Icon(Icons.swap_horiz_rounded, size: 14, color: Colors.black)),
                        ),
                      ),
                    ),
                    // Labels
                    const Positioned(top: 8, left: 12,
                        child: Text('Original', style: TextStyle(fontSize: 11, color: Colors.white70))),
                    const Positioned(top: 8, right: 12,
                        child: Text('Segmented', style: TextStyle(fontSize: 11, color: Colors.white70))),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Quality toggle
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Standard ⚡'), icon: Icon(Icons.flash_on_rounded)),
                    ButtonSegment(value: true, label: Text('High Quality ✨'), icon: Icon(Icons.star_rounded)),
                  ],
                  selected: {_isHighQuality},
                  onSelectionChanged: (v) => setState(() => _isHighQuality = v.first),
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith((s) =>
                      s.contains(WidgetState.selected)
                          ? AppColors.primaryContainer.withOpacity(0.3)
                          : AppColors.surfaceContainerHigh),
                  ),
                ),

                const SizedBox(height: AppSizes.lg),

                Text('Edge Smoothness',
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600,
                        color: AppColors.onSurface)),
                Row(children: [
                  const Text('Rough', style: TextStyle(color: AppColors.outline, fontSize: 12)),
                  Expanded(child: Slider(
                    value: _edgeSmooth, min: 0, max: 100, divisions: 20,
                    activeColor: AppColors.primaryContainer,
                    inactiveColor: AppColors.outlineVariant,
                    onChanged: (v) => setState(() => _edgeSmooth = v),
                  )),
                  const Text('Smooth', style: TextStyle(color: AppColors.outline, fontSize: 12)),
                ]),

                const SizedBox(height: AppSizes.lg),
                GradientButton(label: 'Apply to Timeline', width: double.infinity,
                    onTap: () => context.push('/processing')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
