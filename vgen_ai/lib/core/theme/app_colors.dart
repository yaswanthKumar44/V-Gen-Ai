import 'package:flutter/material.dart';

/// V-GEN AI Design System — All color tokens from DESIGN.md
class AppColors {
  // ── Backgrounds ──────────────────────────────────────────────────────────
  static const Color background              = Color(0xFF131318);
  static const Color surface                 = Color(0xFF1F1F25);
  static const Color surfaceContainerLowest  = Color(0xFF0E0E13);
  static const Color surfaceContainerLow     = Color(0xFF1B1B20);
  static const Color surfaceContainerHigh    = Color(0xFF2A292F);
  static const Color surfaceContainerHighest = Color(0xFF35343A);

  // ── Primary (Electric Blue) ────────────────────────────────────────────
  static const Color primary          = Color(0xFFA5C8FF);
  static const Color primaryContainer = Color(0xFF2792FF);

  // ── Secondary (Violet) ────────────────────────────────────────────────
  static const Color secondary          = Color(0xFFD1BCFF);
  static const Color secondaryContainer = Color(0xFF6800EC);

  // ── Tertiary (Teal AI glow) ────────────────────────────────────────────
  static const Color tertiary = Color(0xFF28DFB5);

  // ── Text ──────────────────────────────────────────────────────────────
  static const Color onSurface        = Color(0xFFE4E1E9);
  static const Color onSurfaceVariant = Color(0xFFC0C7D6);
  static const Color outline          = Color(0xFF8A919F);
  static const Color outlineVariant   = Color(0xFF404753);

  // ── Semantic ──────────────────────────────────────────────────────────
  static const Color error  = Color(0xFFFFB4AB);
  static const Color gold   = Color(0xFFFFD700);
  static const Color green  = Color(0xFF4CAF50);
  static const Color orange = Color(0xFFFF9800);

  // ── AI Pulse Gradient stops ────────────────────────────────────────────
  static const Color gradientStart = Color(0xFF2792FF);
  static const Color gradientEnd   = Color(0xFF6800EC);

  // ── Glassmorphism ─────────────────────────────────────────────────────
  static const Color glassBackground = Color(0xCC1A1A2E); // 80% opacity
  static const Color glassBorder     = Color(0x14FFFFFF); // 8% white

  // ── Glow shadow ───────────────────────────────────────────────────────
  static const Color glowBlue = Color(0x4D2792FF); // 30% opacity

  // ── Prebuilt Gradients ─────────────────────────────────────────────────
  static const LinearGradient aiPulse = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gradientStart, gradientEnd],
  );

  static const LinearGradient aiPulseDiag = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );

  static const LinearGradient textGradient = LinearGradient(
    colors: [Color(0xFF1E90FF), Color(0xFF7B2FFF)],
  );

  static List<BoxShadow> glowShadow({double blur = 12, double spread = 0}) => [
    BoxShadow(color: glowBlue, blurRadius: blur, spreadRadius: spread),
  ];
}
