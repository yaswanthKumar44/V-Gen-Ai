import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Icon wrapped in a neon glow box shadow
class GlowIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final Color glowColor;

  const GlowIcon({
    super.key,
    required this.icon,
    this.color = AppColors.tertiary,
    this.size = 24,
    this.glowColor = AppColors.glowBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: glowColor, blurRadius: 10, spreadRadius: 0),
        ],
      ),
      child: Icon(icon, color: color, size: size),
    );
  }
}
