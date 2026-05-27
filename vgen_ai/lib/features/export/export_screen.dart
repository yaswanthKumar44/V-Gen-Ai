import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key});
  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  String _quality = '1080p';
  String _format = 'MP4';
  bool _reel = true, _tiktok = false, _youtube = true, _whatsapp = false;
  bool _watermark = false;

  static const _qualities = ['720p', '1080p', '4K'];
  static const _formats = ['MP4', 'MOV', 'WebM'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('📤 Export & Share',
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preview
            Container(
              height: 130,
              decoration: BoxDecoration(color: const Color(0xFF0A0A10),
                  borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                  border: Border.all(color: AppColors.outlineVariant)),
              child: const Center(child: Icon(Icons.videocam_outlined,
                  size: 40, color: AppColors.outlineVariant)),
            ),
            const SizedBox(height: AppSizes.xl),

            _label('Export Quality'),
            const SizedBox(height: AppSizes.sm),
            SegmentedButton<String>(
              segments: _qualities.map((q) => ButtonSegment(value: q,
                  label: Text(q, style: const TextStyle(fontSize: 13)))).toList(),
              selected: {_quality},
              onSelectionChanged: (v) => setState(() => _quality = v.first),
            ),
            const SizedBox(height: AppSizes.md),

            _label('Export Format'),
            const SizedBox(height: AppSizes.sm),
            Row(children: _formats.map((f) {
              final sel = _format == f;
              return Padding(
                padding: const EdgeInsets.only(right: AppSizes.sm),
                child: GestureDetector(
                  onTap: () => setState(() => _format = f),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? AppColors.primaryContainer.withOpacity(0.2) : AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                      border: Border.all(color: sel ? AppColors.primaryContainer : AppColors.outlineVariant),
                    ),
                    child: Text(f, style: TextStyle(
                        color: sel ? AppColors.primary : AppColors.outline,
                        fontWeight: sel ? FontWeight.w600 : FontWeight.w400)),
                  ),
                ),
              );
            }).toList()),
            const SizedBox(height: AppSizes.md),

            SwitchListTile(contentPadding: EdgeInsets.zero,
                title: const Text('Add watermark', style: TextStyle(color: AppColors.onSurface, fontSize: 14)),
                subtitle: const Text('Upgrade to Pro to remove', style: TextStyle(color: AppColors.outline, fontSize: 12)),
                value: _watermark, activeColor: AppColors.primaryContainer,
                onChanged: (v) => setState(() => _watermark = v)),

            const SizedBox(height: AppSizes.xl),
            _label('Share Platforms'),
            const SizedBox(height: AppSizes.md),

            GridView.count(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2, crossAxisSpacing: AppSizes.sm, mainAxisSpacing: AppSizes.sm,
              childAspectRatio: 2.5,
              children: [
                _PlatformToggle('📱 Instagram Reel', _reel, (v) => setState(() => _reel = v)),
                _PlatformToggle('🎵 TikTok', _tiktok, (v) => setState(() => _tiktok = v)),
                _PlatformToggle('▶️ YouTube Shorts', _youtube, (v) => setState(() => _youtube = v)),
                _PlatformToggle('💬 WhatsApp Status', _whatsapp, (v) => setState(() => _whatsapp = v)),
              ],
            ),

            const SizedBox(height: AppSizes.xl),
            GradientButton(label: '🚀 Export & Share', width: double.infinity,
                onTap: () {
                  showDialog(context: context, builder: (_) => const _ExportingDialog());
                }),
            const SizedBox(height: AppSizes.lg),
          ],
        ),
      ),
    );
  }

  Widget _label(String t) => Text(t, style: GoogleFonts.inter(
      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onSurface));
}

class _PlatformToggle extends StatelessWidget {
  final String label; final bool value; final ValueChanged<bool> onChanged;
  const _PlatformToggle(this.label, this.value, this.onChanged);
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => onChanged(!value),
    child: Container(
      decoration: BoxDecoration(
        color: value ? AppColors.primaryContainer.withOpacity(0.15) : AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: value ? AppColors.primaryContainer : AppColors.outlineVariant),
      ),
      child: Row(children: [
        const SizedBox(width: AppSizes.sm),
        Checkbox(value: value, onChanged: (v) => onChanged(v ?? false),
            activeColor: AppColors.primaryContainer, side: const BorderSide(color: AppColors.outline)),
        Expanded(child: Text(label, style: TextStyle(fontSize: 12,
            color: value ? AppColors.primary : AppColors.outline))),
      ]),
    ),
  );
}

class _ExportingDialog extends StatefulWidget {
  const _ExportingDialog();
  @override
  State<_ExportingDialog> createState() => _ExportingDialogState();
}

class _ExportingDialogState extends State<_ExportingDialog> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..forward();
    _ctrl.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pop(context); // close dialog
        context.push('/success');
      }
    });
  }
  
  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    backgroundColor: AppColors.surfaceContainerHigh,
    content: Column(mainAxisSize: MainAxisSize.min, children: [
      AnimatedBuilder(
        animation: _ctrl,
        builder: (context, child) => CircularProgressIndicator(
          value: _ctrl.value,
          color: AppColors.primaryContainer,
          backgroundColor: AppColors.surfaceContainerLow,
        ),
      ),
      const SizedBox(height: AppSizes.md),
      AnimatedBuilder(
        animation: _ctrl,
        builder: (context, child) => Text(
          'Exporting video... ${(_ctrl.value * 100).toInt()}%',
          style: const TextStyle(color: AppColors.onSurface),
        ),
      ),
      const SizedBox(height: AppSizes.md),
    ]),
  );
}
