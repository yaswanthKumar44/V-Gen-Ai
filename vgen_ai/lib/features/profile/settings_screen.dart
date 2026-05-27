import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.lg),
        children: [
          _SectionHeader('Preferences'),
          _SettingsTile(Icons.dark_mode_rounded, 'App Theme', 'Dark'),
          _SettingsTile(Icons.language_rounded, 'App Language', 'English'),
          
          const SizedBox(height: AppSizes.lg),
          _SectionHeader('Video Processing'),
          _SettingsTile(Icons.high_quality_rounded, 'Default Export Quality', '1080p'),
          SwitchListTile(
            title: Text('Hardware Acceleration', style: GoogleFonts.inter(fontSize: 14, color: AppColors.onSurface)),
            subtitle: const Text('Use GPU for faster rendering', style: TextStyle(fontSize: 12, color: AppColors.outline)),
            value: true,
            onChanged: (v) {},
            activeColor: AppColors.primaryContainer,
          ),
          
          const SizedBox(height: AppSizes.lg),
          _SectionHeader('Account'),
          _SettingsTile(Icons.security_rounded, 'Privacy & Security', ''),
          _SettingsTile(Icons.data_usage_rounded, 'Data & Storage', '1.2 GB used'),
          
          const SizedBox(height: AppSizes.xl),
          Center(
            child: Text('V-GEN AI v1.0.0', style: GoogleFonts.inter(color: AppColors.outlineVariant, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSizes.sm),
    child: Text(title, style: GoogleFonts.inter(
      fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.primaryContainer)),
  );
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title, trailing;
  const _SettingsTile(this.icon, this.title, this.trailing);

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: AppColors.outline),
    title: Text(title, style: GoogleFonts.inter(fontSize: 14, color: AppColors.onSurface)),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (trailing.isNotEmpty) 
          Text(trailing, style: const TextStyle(fontSize: 13, color: AppColors.outline)),
        const SizedBox(width: 8),
        const Icon(Icons.chevron_right_rounded, color: AppColors.outlineVariant),
      ],
    ),
    onTap: () {},
  );
}
