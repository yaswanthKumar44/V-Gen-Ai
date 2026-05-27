import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../constants/app_sizes.dart';

/// Gradient button matching the AI Pulse design (#2792FF → #6800EC)
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final double? width;
  final double height;
  final double fontSize;
  final EdgeInsets? padding;
  final IconData? icon;

  const GradientButton({
    super.key,
    required this.label,
    this.onTap,
    this.width,
    this.height = 48,
    this.fontSize = 14,
    this.padding,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSizes.md),
        decoration: BoxDecoration(
          gradient: AppColors.aiPulse,
          borderRadius: BorderRadius.circular(AppSizes.radiusButton),
          boxShadow: AppColors.glowShadow(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: width == null ? MainAxisSize.min : MainAxisSize.max,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: fontSize + 2),
              const SizedBox(width: AppSizes.xs),
            ],
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
