import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';
import '../../core/widgets/credit_badge.dart';

class EnvironmentPickerScreen extends StatefulWidget {
  const EnvironmentPickerScreen({super.key});
  @override
  State<EnvironmentPickerScreen> createState() => _EnvironmentPickerScreenState();
}

class _EnvironmentPickerScreenState extends State<EnvironmentPickerScreen> {
  String _filter = 'Free';
  static const _filters = ['Free', 'Premium', 'Credits Required'];

  static final _environments = [
    _Env('Modern Studio', '🎬', 'free'),
    _Env('City Skyline', '🌆', 'free'),
    _Env('Beach Sunset', '🌅', 'credits', credits: 50),
    _Env('Royal Palace', '🏰', 'credits', credits: 80),
    _Env('Forest Glade', '🌿', 'free'),
    _Env('Space Station', '🚀', 'premium'),
    _Env('Neon City', '🌃', 'premium'),
    _Env('Mountain Peak', '⛰️', 'free'),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _environments.where((e) {
      if (_filter == 'Free') return e.type == 'free';
      if (_filter == 'Premium') return e.type == 'premium';
      return e.type == 'credits';
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('🌍 Choose Environment',
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(width: AppSizes.sm),
          const CreditBadge(credits: 120),
        ]),
        backgroundColor: AppColors.background,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Row(
              children: _filters.map((f) {
                final sel = _filter == f;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _filter = f),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: const EdgeInsets.symmetric(vertical: AppSizes.sm),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.primaryContainer.withOpacity(0.2) : AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                        border: Border.all(
                          color: sel ? AppColors.primaryContainer : AppColors.outlineVariant,
                        ),
                      ),
                      child: Text(f, textAlign: TextAlign.center,
                          style: GoogleFonts.inter(fontSize: 12,
                              color: sel ? AppColors.primary : AppColors.outline,
                              fontWeight: sel ? FontWeight.w600 : FontWeight.w400)),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(AppSizes.md),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSizes.md,
                mainAxisSpacing: AppSizes.md,
                childAspectRatio: 1.2,
              ),
              itemCount: filtered.length,
              itemBuilder: (ctx, i) => _EnvCard(env: filtered[i],
                  onTap: () {
                    if (filtered[i].type == 'premium') {
                      context.push('/pricing');
                    } else {
                      context.pop();
                    }
                  }),
            ),
          ),
        ],
      ),
    );
  }
}

class _Env {
  final String name, emoji, type;
  final int credits;
  _Env(this.name, this.emoji, this.type, {this.credits = 0});
}

class _EnvCard extends StatelessWidget {
  final _Env env;
  final VoidCallback onTap;
  const _EnvCard({required this.env, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Stack(
          children: [
            Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(env.emoji, style: const TextStyle(fontSize: 36)),
              const SizedBox(height: 8),
              Text(env.name, textAlign: TextAlign.center,
                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500,
                      color: AppColors.onSurface)),
            ])),
            Positioned(top: 8, right: 8, child: _badge()),
          ],
        ),
      ),
    );
  }

  Widget _badge() {
    switch (env.type) {
      case 'free':
        return Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: AppColors.green.withOpacity(0.8), borderRadius: BorderRadius.circular(4)),
            child: const Text('FREE', style: TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.w700)));
      case 'premium':
        return Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: AppColors.secondaryContainer.withOpacity(0.9), borderRadius: BorderRadius.circular(4)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.lock_rounded, size: 10, color: Colors.white),
              const SizedBox(width: 2),
              const Text('PRO', style: TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.w700)),
            ]));
      default:
        return Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: AppColors.primaryContainer.withOpacity(0.8), borderRadius: BorderRadius.circular(4)),
            child: Text('💎 ${env.credits} pts', style: const TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.w700)));
    }
  }
}
