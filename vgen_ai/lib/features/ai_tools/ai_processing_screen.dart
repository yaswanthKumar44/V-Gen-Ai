import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';

class AiProcessingScreen extends StatefulWidget {
  const AiProcessingScreen({super.key});
  @override
  State<AiProcessingScreen> createState() => _AiProcessingScreenState();
}

class _AiProcessingScreenState extends State<AiProcessingScreen>
    with SingleTickerProviderStateMixin {
  int _msgIndex = 0;
  bool _showCancel = false;
  double _progress = 0.0;
  late Timer _msgTimer;
  late Timer _progressTimer;

  static const _messages = [
    'Analyzing your subject...',
    'Applying AI magic...',
    'Matching lighting conditions...',
    'Almost ready...',
  ];

  @override
  void initState() {
    super.initState();
    _msgTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      setState(() => _msgIndex = (_msgIndex + 1) % _messages.length);
    });
    _progressTimer = Timer.periodic(const Duration(milliseconds: 60), (_) {
      setState(() {
        _progress = (_progress + 0.008).clamp(0.0, 0.95);
      });
    });
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) setState(() => _showCancel = true);
    });
  }

  @override
  void dispose() {
    _msgTimer.cancel();
    _progressTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background.withOpacity(0.97),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated logo + glow ring
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: AppColors.primaryContainer.withOpacity(0.3),
                        width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryContainer.withOpacity(0.2),
                        blurRadius: 30,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                ),
                ShaderMask(
                  shaderCallback: (b) =>
                      AppColors.textGradient.createShader(b),
                  child: Text(
                    'V-GEN',
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            )
                .animate(onPlay: (c) => c.repeat())
                .scaleXY(
                    begin: 1.0,
                    end: 1.05,
                    duration: 1500.ms,
                    curve: Curves.easeInOut)
                .then()
                .scaleXY(begin: 1.05, end: 1.0, duration: 1500.ms),

            const SizedBox(height: AppSizes.xl),

            // AI Brain visual (emoji placeholder for Lottie)
            const Text('🧠', style: TextStyle(fontSize: 56))
                .animate(onPlay: (c) => c.repeat())
                .shimmer(duration: 1800.ms, color: AppColors.primaryContainer),

            const SizedBox(height: AppSizes.xl),

            // Animated message
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, anim) => FadeTransition(
                opacity: anim,
                child: child,
              ),
              child: Text(
                _messages[_msgIndex],
                key: ValueKey(_msgIndex),
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: AppSizes.xl),

            // Gradient progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Container(
                  height: 4,
                  color: AppColors.surfaceContainerHigh,
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: _progress,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: AppColors.aiPulse,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSizes.xl),

            if (_showCancel)
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.inter(
                      color: AppColors.outline, fontSize: 14),
                ),
              ).animate().fadeIn(duration: 300.ms),
          ],
        ),
      ),
    );
  }
}
