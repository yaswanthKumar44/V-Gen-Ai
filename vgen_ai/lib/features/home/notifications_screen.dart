import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _notifications = [
    {
      'title': 'Render Complete! 🎉',
      'body': 'Your "Neon Pulse Matrix" video has finished rendering and is ready to share.',
      'time': '2m ago',
      'icon': Icons.check_circle_rounded,
      'color': AppColors.green,
    },
    {
      'title': 'New Trending Audio 🎵',
      'body': '"Cyberpunk Dreams" is going viral. Use it before the trend ends!',
      'time': '1h ago',
      'icon': Icons.music_note_rounded,
      'color': Colors.amber,
    },
    {
      'title': 'Viral Score Boost 🚀',
      'body': 'Your recent vlog just crossed 85% viral potential! Keep up the good work.',
      'time': '3h ago',
      'icon': Icons.trending_up_rounded,
      'color': AppColors.primary,
    },
    {
      'title': 'Template Featured 🌟',
      'body': 'Your "Wedding Glow Reel" template was featured in the top 10 list this week.',
      'time': '1d ago',
      'icon': Icons.star_rounded,
      'color': AppColors.tertiary,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Notifications', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
        leading: const BackButton(),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all_rounded, color: AppColors.outline),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notifications marked as read.')),
              );
            },
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppSizes.md),
        itemCount: _notifications.length,
        separatorBuilder: (_, __) => const SizedBox(height: AppSizes.md),
        itemBuilder: (ctx, i) {
          final n = _notifications[i];
          return Container(
            padding: const EdgeInsets.all(AppSizes.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSizes.radiusCard),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (n['color'] as Color).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(n['icon'] as IconData, color: n['color'] as Color, size: 24),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              n['title'] as String,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                          Text(
                            n['time'] as String,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: AppColors.outline,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        n['body'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
