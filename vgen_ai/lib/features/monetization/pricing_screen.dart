import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class PricingScreen extends StatefulWidget {
  const PricingScreen({super.key});
  @override
  State<PricingScreen> createState() => _PricingScreenState();
}

class _PricingScreenState extends State<PricingScreen> {
  int _dailyPlan = 29;
  int _monthlyPlan = 199;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('💎 Upgrade V-GEN AI',
            style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Unlock all AI features. Made for Indian creators.',
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.onSurfaceVariant)),
            const SizedBox(height: AppSizes.xl),

            // Free plan
            _PlanCard(
              title: 'Free Plan',
              badge: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(6)),
                  child: const Text('Current Plan', style: TextStyle(fontSize: 11, color: AppColors.outline))),
              features: const ['Basic backgrounds', 'Limited export (720p)', 'Watermark on videos'],
              button: Container(
                height: 44, alignment: Alignment.center,
                decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                    border: Border.all(color: AppColors.outlineVariant)),
                child: const Text('Current Plan', style: TextStyle(color: AppColors.outline)),
              ),
              borderColor: AppColors.outlineVariant,
            ),
            const SizedBox(height: AppSizes.md),

            // Daily plan
            _PlanCard(
              title: 'Daily Access ⚡',
              features: const ['No watermark', 'HD export', 'Basic AI tools'],
              extraWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [29, 49, 99].map((p) => RadioListTile<int>(
                  contentPadding: EdgeInsets.zero,
                  title: Text('₹$p / day', style: GoogleFonts.inter(
                      fontSize: 13, color: AppColors.onSurface)),
                  value: p, groupValue: _dailyPlan,
                  activeColor: AppColors.primaryContainer,
                  onChanged: (v) => setState(() => _dailyPlan = v!),
                )).toList(),
              ),
              button: GradientButton(label: 'Buy Daily Pass', width: double.infinity,
                  onTap: () => _showPayment(context, _dailyPlan)),
              borderColor: AppColors.primaryContainer,
            ),
            const SizedBox(height: AppSizes.md),

            // Pro plan (recommended)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                gradient: LinearGradient(
                  colors: [AppColors.gradientStart.withOpacity(0.15),
                    AppColors.gradientEnd.withOpacity(0.15)],
                ),
                boxShadow: AppColors.glowShadow(blur: 20),
              ),
              child: _PlanCard(
                title: 'Pro Creator 🚀',
                badge: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(gradient: AppColors.aiPulse,
                        borderRadius: BorderRadius.circular(6)),
                    child: const Text('⭐ RECOMMENDED', style: TextStyle(
                        fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700))),
                features: const ['All AI tools', 'Virtual Production', 'Viral Predictor',
                  'No watermark', 'HD export', 'Priority support'],
                extraWidget: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [199, 299, 399].map((p) => RadioListTile<int>(
                    contentPadding: EdgeInsets.zero,
                    title: Text('₹$p / month', style: GoogleFonts.inter(
                        fontSize: 13, color: AppColors.onSurface)),
                    value: p, groupValue: _monthlyPlan,
                    activeColor: AppColors.primaryContainer,
                    onChanged: (v) => setState(() => _monthlyPlan = v!),
                  )).toList(),
                ),
                button: GradientButton(label: 'Go Pro', width: double.infinity,
                    onTap: () => _showPayment(context, _monthlyPlan)),
                borderColor: AppColors.primaryContainer,
                transparent: true,
              ),
            ),
            const SizedBox(height: AppSizes.md),

            // 6-month plan
            _PlanCard(
              title: '6-Month Value Pack 💰',
              badge: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.gold.withOpacity(0.5))),
                  child: Text('Best Value — Save 40%', style: TextStyle(
                      fontSize: 10, color: AppColors.gold, fontWeight: FontWeight.w700))),
              features: const ['All Pro features', 'Team collaboration', 'Early access to new AI'],
              extraWidget: Row(children: [
                Text('₹1599', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700,
                    color: AppColors.gold)),
                const SizedBox(width: AppSizes.sm),
                Text('₹2394', style: GoogleFonts.inter(fontSize: 14, color: AppColors.outline,
                    decoration: TextDecoration.lineThrough)),
              ]),
              button: Container(
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [AppColors.gold, Colors.orange]),
                  borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                ),
                child: const Center(child: Text('Subscribe 6 Months',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
              ),
              borderColor: AppColors.gold,
            ),
            const SizedBox(height: AppSizes.xl),

            const Divider(color: AppColors.outlineVariant),
            const SizedBox(height: AppSizes.md),
            Center(child: Text('OR EARN MONEY', style: GoogleFonts.inter(
                fontSize: 12, color: AppColors.outline, letterSpacing: 1))),
            const SizedBox(height: AppSizes.md),

            Container(
              padding: const EdgeInsets.all(AppSizes.md),
              decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                  border: Border.all(color: AppColors.outlineVariant)),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('🛒 Sell Your Templates', style: GoogleFonts.inter(
                      fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                  Text('Earn from your creations. 5–10% platform fee only.',
                      style: GoogleFonts.inter(fontSize: 12, color: AppColors.onSurfaceVariant)),
                ])),
                TextButton(onPressed: () => context.push('/marketplace'),
                    child: const Text('Start Selling',
                        style: TextStyle(color: AppColors.primaryContainer, fontSize: 12))),
              ]),
            ),
            const SizedBox(height: AppSizes.xl),
          ],
        ),
      ),
    );
  }

  void _showPayment(BuildContext context, int amount) {
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: AppColors.surfaceContainerHigh,
      title: const Text('Payment', style: TextStyle(color: AppColors.onSurface)),
      content: Text('₹$amount — Razorpay integration ready.',
          style: const TextStyle(color: AppColors.onSurfaceVariant)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        GestureDetector(
          onTap: () { Navigator.pop(context); context.push('/success'); },
          child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(gradient: AppColors.aiPulse,
                  borderRadius: BorderRadius.circular(8)),
              child: const Text('Pay Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
        ),
      ],
    ));
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final Widget? badge;
  final List<String> features;
  final Widget? extraWidget;
  final Widget button;
  final Color borderColor;
  final bool transparent;

  const _PlanCard({
    required this.title, this.badge, required this.features,
    this.extraWidget, required this.button, required this.borderColor,
    this.transparent = false,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSizes.md),
    decoration: BoxDecoration(
      color: transparent ? Colors.transparent : AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      border: Border.all(color: borderColor),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700,
            color: AppColors.onSurface)),
        if (badge != null) ...[const SizedBox(width: AppSizes.sm), badge!],
      ]),
      const SizedBox(height: AppSizes.sm),
      ...features.map((f) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(children: [
          const Icon(Icons.check_circle_rounded, size: 14, color: AppColors.green),
          const SizedBox(width: 6),
          Text(f, style: GoogleFonts.inter(fontSize: 12, color: AppColors.onSurfaceVariant)),
        ]),
      )),
      if (extraWidget != null) ...[const SizedBox(height: AppSizes.sm), extraWidget!],
      const SizedBox(height: AppSizes.md),
      button,
    ]),
  );
}
