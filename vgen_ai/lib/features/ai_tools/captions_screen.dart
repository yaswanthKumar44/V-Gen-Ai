import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class CaptionsScreen extends StatefulWidget {
  const CaptionsScreen({super.key});
  @override
  State<CaptionsScreen> createState() => _CaptionsScreenState();
}

class _CaptionsScreenState extends State<CaptionsScreen> {
  int _langIdx = 0;
  String _style = 'Default';
  Color _captionColor = AppColors.primaryContainer;

  static const _langs = ['🇬🇧 English', 'తెలుగు', 'हिंदी'];
  static const _styles = ['Default', 'Bold', 'Cinematic', 'Neon Glow', 'Word-by-Word'];
  static final _colors = [
    AppColors.primaryContainer, AppColors.secondaryContainer,
    AppColors.tertiary, Colors.red, Colors.orange, Colors.white, Colors.yellow, Colors.pink,
  ];

  static const _captions = [
    _Caption('00:00 – 00:05', 'Welcome to V-GEN AI, the best video editor'),
    _Caption('00:05 – 00:12', 'Create stunning reels with AI-powered tools'),
    _Caption('00:12 – 00:20', 'Go viral with trending templates and hashtags'),
    _Caption('00:20 – 00:28', 'Available in Telugu, Hindi and English'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('📝 Auto Captions',
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.background,
      ),
      body: Column(
        children: [
          // Video preview
          Container(
            height: 160,
            margin: const EdgeInsets.all(AppSizes.md),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0A10),
              borderRadius: BorderRadius.circular(AppSizes.radiusCard),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: const Center(child: Icon(Icons.videocam_outlined,
                size: 40, color: AppColors.outlineVariant)),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Language selector
                  SegmentedButton<int>(
                    segments: List.generate(_langs.length, (i) =>
                        ButtonSegment(value: i, label: Text(_langs[i],
                            style: const TextStyle(fontSize: 12)))),
                    selected: {_langIdx},
                    onSelectionChanged: (v) => setState(() => _langIdx = v.first),
                  ),
                  const SizedBox(height: AppSizes.md),

                  // Captions list
                  ..._captions.map((c) => _CaptionBlock(caption: c)),
                  const SizedBox(height: AppSizes.md),

                  // Style row
                  Text('Style', style: GoogleFonts.inter(fontSize: 14,
                      fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                  const SizedBox(height: AppSizes.sm),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _styles.length,
                      separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
                      itemBuilder: (ctx, i) {
                        final sel = _style == _styles[i];
                        return GestureDetector(
                          onTap: () => setState(() => _style = _styles[i]),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: 6),
                            decoration: BoxDecoration(
                              color: sel ? AppColors.primaryContainer.withOpacity(0.2) : AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                              border: Border.all(color: sel ? AppColors.primaryContainer : AppColors.outlineVariant),
                            ),
                            child: Text(_styles[i], style: GoogleFonts.inter(
                                fontSize: 12,
                                color: sel ? AppColors.primary : AppColors.outline)),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),

                  // Color picker row
                  Text('Caption Color', style: GoogleFonts.inter(fontSize: 14,
                      fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                  const SizedBox(height: AppSizes.sm),
                  Row(
                    children: _colors.map((c) => GestureDetector(
                      onTap: () => setState(() => _captionColor = c),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _captionColor == c ? Colors.white : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  GradientButton(label: 'Export with Captions', width: double.infinity,
                      onTap: () => context.push('/export')),
                  const SizedBox(height: AppSizes.lg),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Caption {
  final String time, text;
  const _Caption(this.time, this.text);
}

class _CaptionBlock extends StatefulWidget {
  final _Caption caption;
  const _CaptionBlock({required this.caption});
  @override
  State<_CaptionBlock> createState() => _CaptionBlockState();
}

class _CaptionBlockState extends State<_CaptionBlock> {
  late final TextEditingController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.caption.text);
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.sm),
      padding: const EdgeInsets.all(AppSizes.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.caption.time,
                    style: const TextStyle(fontSize: 11, color: AppColors.tertiary,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                TextField(
                  controller: _ctrl,
                  style: const TextStyle(fontSize: 13, color: AppColors.onSurface),
                  maxLines: null,
                  decoration: const InputDecoration(
                    isDense: true, border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(icon: const Icon(Icons.edit_rounded, size: 16, color: AppColors.outline), onPressed: () {}),
              IconButton(icon: const Icon(Icons.delete_rounded, size: 16, color: AppColors.error), onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }
}
