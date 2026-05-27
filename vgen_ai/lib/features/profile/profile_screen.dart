import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _stats = [
    _Stat('Videos', '24'),
    _Stat('Views', '1.2M'),
    _Stat('Revenue', '₹4.8K'),
  ];

  static final _menuItems = [
    _MenuItem(Icons.palette_rounded, 'Brand Kit', '/brand-kit'),
    _MenuItem(Icons.star_rounded, 'Upgrade Pro', '/pricing'),
    _MenuItem(Icons.store_rounded, 'Marketplace', '/marketplace'),
    _MenuItem(Icons.help_outline_rounded, 'Help & FAQ', '/help'),
    _MenuItem(Icons.feedback_outlined, 'Feedback', '/feedback'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Profile', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
        actions: [
          IconButton(icon: const Icon(Icons.settings_rounded, color: AppColors.outline), onPressed: () => context.push('/settings')),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero card
            Container(
              margin: const EdgeInsets.all(AppSizes.lg),
              padding: const EdgeInsets.all(AppSizes.lg),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryContainer.withOpacity(0.2),
                    AppColors.secondaryContainer.withOpacity(0.2)],
                ),
                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                border: Border.all(color: AppColors.primaryContainer.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  const CircleAvatar(radius: 40, backgroundColor: AppColors.surfaceContainerHigh,
                      child: Text('🎬', style: TextStyle(fontSize: 36))),
                  const SizedBox(height: AppSizes.md),
                  Text('Creator Studio', style: GoogleFonts.inter(
                      fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                  const SizedBox(height: 4),
                  Text('@vgencreator', style: GoogleFonts.inter(
                      fontSize: 13, color: AppColors.outline)),
                  const SizedBox(height: AppSizes.md),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: AppColors.aiPulse,
                      borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                    ),
                    child: const Text('💎 PRO Creator', style: TextStyle(
                        fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: AppSizes.lg),
                  // Stats
                  Row(
                    children: _stats.map((s) => Expanded(
                      child: Column(children: [
                        Text(s.value, style: GoogleFonts.inter(
                            fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary)),
                        Text(s.label, style: GoogleFonts.inter(
                            fontSize: 12, color: AppColors.outline)),
                      ]),
                    )).toList(),
                  ),
                ],
              ),
            ),

            // Menu items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
              child: Column(
                children: _menuItems.map((item) => _MenuRow(item: item)).toList(),
              ),
            ),

            const SizedBox(height: AppSizes.xl),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                  ),
                ),
                onPressed: () async {
                  final p = await SharedPreferences.getInstance();
                  // For the demo flow, we reset onboarding so the user sees the new login flow again
                  await p.setBool('onboarding_complete', false);
                  if (context.mounted) context.go('/splash');
                },
                child: const SizedBox(
                  height: 44,
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.logout_rounded, color: AppColors.error, size: 18),
                    SizedBox(width: 8),
                    Text('Sign Out', style: TextStyle(color: AppColors.error)),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _Stat { final String label, value;
  const _Stat(this.label, this.value); }

class _MenuItem { final IconData icon; final String title, route;
  const _MenuItem(this.icon, this.title, this.route); }

class _MenuRow extends StatelessWidget {
  final _MenuItem item;
  const _MenuRow({required this.item});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => context.push(item.route),
    child: Container(
      margin: const EdgeInsets.only(bottom: AppSizes.sm),
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
          border: Border.all(color: AppColors.outlineVariant)),
      child: Row(children: [
        Icon(item.icon, color: AppColors.primary, size: 20),
        const SizedBox(width: AppSizes.md),
        Expanded(child: Text(item.title, style: GoogleFonts.inter(
            fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.onSurface))),
        const Icon(Icons.chevron_right_rounded, color: AppColors.outline, size: 20),
      ]),
    ),
  );
}
