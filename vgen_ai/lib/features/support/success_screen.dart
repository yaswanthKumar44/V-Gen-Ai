import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120, height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle, gradient: AppColors.aiPulse,
                  boxShadow: AppColors.glowShadow(blur: 30),
                ),
                child: const Center(child: Icon(Icons.check_rounded, color: Colors.white, size: 60)),
              ),
              const SizedBox(height: AppSizes.xl),
              ShaderMask(
                shaderCallback: (b) => AppColors.textGradient.createShader(b),
                child: Text('You\'re Live! 🚀',
                    style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
              ),
              const SizedBox(height: AppSizes.md),
              Text('Your video has been exported & shared!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(fontSize: 15, color: AppColors.onSurfaceVariant)),
              const SizedBox(height: AppSizes.xl),
              GradientButton(label: '🎬 Create Another', width: double.infinity,
                  onTap: () => context.go('/home')),
              const SizedBox(height: AppSizes.md),
              TextButton(onPressed: () => context.go('/home'),
                  child: Text('Go to Home', style: GoogleFonts.inter(color: AppColors.outline))),
            ],
          ),
        ),
      ),
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});
  static const _faqs = [
    _FAQ('How do I remove background noise?', 'Go to Editor → AI Tools → Audio Denoise. It works in one tap.'),
    _FAQ('What is the Viral Predictor?', 'It analyzes your video content and gives a 0–100 viral potential score.'),
    _FAQ('Can I use Telugu captions?', 'Yes! Auto Captions supports Telugu, Hindi, and English.'),
    _FAQ('How to sell templates?', 'Go to Profile → Marketplace. You earn 90–95% of each sale.'),
    _FAQ('What are credits?', 'Credits (💎 pts) unlock premium AI environments. Earn by sharing videos.'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Help & FAQ'), backgroundColor: AppColors.background),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.lg),
        children: [
          Text('Frequently Asked Questions', style: GoogleFonts.inter(
              fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
          const SizedBox(height: AppSizes.md),
          ..._faqs.map((f) => _FAQCard(faq: f)),
          const SizedBox(height: AppSizes.xl),
          Text('Still need help?', style: GoogleFonts.inter(
              fontSize: 14, color: AppColors.onSurfaceVariant)),
          const SizedBox(height: AppSizes.md),
          GradientButton(label: '💬 Contact Support', width: double.infinity,
              onTap: () => context.push('/feedback')),
        ],
      ),
    );
  }
}

class _FAQ { final String q, a; const _FAQ(this.q, this.a); }

class _FAQCard extends StatefulWidget {
  final _FAQ faq;
  const _FAQCard({required this.faq});
  @override
  State<_FAQCard> createState() => _FAQCardState();
}

class _FAQCardState extends State<_FAQCard> {
  bool _open = false;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => setState(() => _open = !_open),
    child: Container(
      margin: const EdgeInsets.only(bottom: AppSizes.sm),
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSizes.radiusCard),
          border: Border.all(color: _open ? AppColors.primaryContainer : AppColors.outlineVariant)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(widget.faq.q, style: GoogleFonts.inter(
              fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onSurface))),
          Icon(_open ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
              color: AppColors.outline),
        ]),
        if (_open) ...[
          const SizedBox(height: AppSizes.sm),
          Text(widget.faq.a, style: GoogleFonts.inter(fontSize: 13, color: AppColors.onSurfaceVariant)),
        ],
      ]),
    ),
  );
}

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Feedback'), backgroundColor: AppColors.background),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('We\'d love your feedback!', style: GoogleFonts.inter(
                fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
            const SizedBox(height: AppSizes.md),
            const TextField(
              maxLines: 5,
              style: TextStyle(color: AppColors.onSurface),
              decoration: InputDecoration(
                hintText: 'What can we improve?',
                hintStyle: TextStyle(color: AppColors.outline),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            GradientButton(label: 'Send Feedback', width: double.infinity,
                onTap: () { context.pop(); }),
          ],
        ),
      ),
    );
  }
}
