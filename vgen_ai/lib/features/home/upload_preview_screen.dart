import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class UploadPreviewScreen extends StatefulWidget {
  const UploadPreviewScreen({super.key});

  @override
  State<UploadPreviewScreen> createState() => _UploadPreviewScreenState();
}

class _UploadPreviewScreenState extends State<UploadPreviewScreen> {
  XFile? _selectedMedia;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;

  Future<void> _pickMedia() async {
    setState(() => _isLoading = true);
    try {
      final XFile? media = await _picker.pickMedia();
      if (media != null) {
        setState(() => _selectedMedia = media);
      }
    } catch (e) {
      debugPrint('Error picking media: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Upload Media', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
        leading: const BackButton(),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_selectedMedia == null) ...[
                const Icon(Icons.cloud_upload_outlined, size: 80, color: AppColors.primaryContainer),
                const SizedBox(height: AppSizes.md),
                Text('Select a video or image', style: GoogleFonts.inter(fontSize: 18, color: AppColors.onSurfaceVariant)),
                const SizedBox(height: AppSizes.xl),
                _isLoading
                    ? const CircularProgressIndicator(color: AppColors.primary)
                    : GradientButton(label: 'Browse Files', onTap: _pickMedia),
              ] else ...[
                Container(
                  padding: const EdgeInsets.all(AppSizes.md),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                    border: Border.all(color: AppColors.primaryContainer.withOpacity(0.3)),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                        child: kIsWeb
                            ? Image.network(_selectedMedia!.path, height: 200, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.insert_drive_file, size: 80, color: AppColors.outline))
                            : Image.file(File(_selectedMedia!.path), height: 200, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.insert_drive_file, size: 80, color: AppColors.outline)),
                      ),
                      const SizedBox(height: AppSizes.md),
                      Text(_selectedMedia!.name, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: AppColors.onSurface), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: AppSizes.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextButton.icon(
                            onPressed: () => setState(() => _selectedMedia = null),
                            icon: const Icon(Icons.delete_outline, color: AppColors.error),
                            label: const Text('Remove', style: TextStyle(color: AppColors.error)),
                          ),
                          GradientButton(label: 'Use Media', onTap: () => context.push('/editor'), height: 36, fontSize: 13),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
