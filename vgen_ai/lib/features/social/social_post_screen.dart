import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class SocialPostScreen extends StatefulWidget {
  const SocialPostScreen({super.key});
  @override
  State<SocialPostScreen> createState() => _SocialPostScreenState();
}

class _SocialPostScreenState extends State<SocialPostScreen> {
  final _captionCtrl = TextEditingController();
  bool _reel = true, _tiktok = false, _youtube = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Social Share'), backgroundColor: AppColors.background),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 130, decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                border: Border.all(color: AppColors.outlineVariant)),
                child: const Center(child: Icon(Icons.video_library_rounded,
                    size: 40, color: AppColors.outlineVariant))),
            const SizedBox(height: AppSizes.md),
            TextField(
              controller: _captionCtrl, maxLines: 3,
              style: const TextStyle(color: AppColors.onSurface),
              decoration: const InputDecoration(
                hintText: 'Write a caption...',
                hintStyle: TextStyle(color: AppColors.outline),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppSizes.md),
            SwitchListTile(contentPadding: EdgeInsets.zero,
                title: const Text('Instagram Reel', style: TextStyle(color: AppColors.onSurface, fontSize: 14)),
                value: _reel, activeColor: AppColors.primaryContainer,
                onChanged: (v) => setState(() => _reel = v)),
            SwitchListTile(contentPadding: EdgeInsets.zero,
                title: const Text('TikTok', style: TextStyle(color: AppColors.onSurface, fontSize: 14)),
                value: _tiktok, activeColor: AppColors.primaryContainer,
                onChanged: (v) => setState(() => _tiktok = v)),
            SwitchListTile(contentPadding: EdgeInsets.zero,
                title: const Text('YouTube Shorts', style: TextStyle(color: AppColors.onSurface, fontSize: 14)),
                value: _youtube, activeColor: AppColors.primaryContainer,
                onChanged: (v) => setState(() => _youtube = v)),
            const Spacer(),
            GradientButton(label: '🚀 Post Now', width: double.infinity, onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}
