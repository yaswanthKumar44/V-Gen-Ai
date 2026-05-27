import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

/// Refined timeline screen (full precision editing view)
class RefinedTimelineScreen extends StatelessWidget {
  const RefinedTimelineScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Timeline Editor', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.background,
      ),
      body: const Center(
        child: Text('🎚️ Precision Timeline\n(Full implementation in editor_screen.dart)',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 14)),
      ),
    );
  }
}
