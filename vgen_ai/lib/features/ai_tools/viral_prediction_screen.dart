import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class ViralPredictionScreen extends StatefulWidget {
  const ViralPredictionScreen({super.key});
  @override
  State<ViralPredictionScreen> createState() => _ViralPredictionScreenState();
}

class _ViralPredictionScreenState extends State<ViralPredictionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scoreAnim;
  static const _targetScore = 78;

  static const _breakdown = [
    _ScoreItem('📌 Trending Topics', 82, AppColors.primaryContainer),
    _ScoreItem('⏱ Watch Time', 74, AppColors.secondaryContainer),
    _ScoreItem('🎵 Audio Score', 80, AppColors.tertiary),
    _ScoreItem('# Hashtag Relevance', 71, Colors.amber),
  ];

  static const _suggestions = [
    '➕ Add trending hashtags',
    '✂️ Trim intro < 3 seconds',
    '📝 Add auto-captions',
    '🎵 Use trending audio',
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _scoreAnim = Tween<double>(begin: 0, end: _targetScore / 100)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('🔮 Viral Score Analyzer',
            style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 16)),
        backgroundColor: AppColors.background,
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          children: [
            // Score Arc
            AnimatedBuilder(
              animation: _scoreAnim,
              builder: (_, __) => _ScoreArc(score: _scoreAnim.value),
            ),

            const SizedBox(height: AppSizes.xl),

            // Breakdown grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSizes.md,
                mainAxisSpacing: AppSizes.md,
                childAspectRatio: 1.6,
              ),
              itemCount: _breakdown.length,
              itemBuilder: (_, i) => _ScoreCard(item: _breakdown[i]),
            ),

            const SizedBox(height: AppSizes.xl),

            // Suggestions
            Container(
              padding: const EdgeInsets.all(AppSizes.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('💡 Improve Your Score',
                      style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface)),
                  const SizedBox(height: AppSizes.md),
                  ..._suggestions.map((s) => Padding(
                        padding:
                            const EdgeInsets.only(bottom: AppSizes.sm),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSizes.md, vertical: AppSizes.sm),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.1),
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusCard),
                            border: Border.all(
                                color: Colors.orange.withOpacity(0.3)),
                          ),
                          child: Text(s,
                              style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: Colors.orange[300])),
                        ),
                      )),
                ],
              ),
            ),

            const SizedBox(height: AppSizes.xl),

            GradientButton(
              label: 'Optimize Now',
              width: double.infinity,
              onTap: () => context.push('/captions'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreArc extends StatelessWidget {
  final double score; // 0–1
  const _ScoreArc({required this.score});

  Color get _color {
    if (score >= 0.7) return AppColors.green;
    if (score >= 0.4) return Colors.amber;
    return AppColors.error;
  }

  String get _label {
    if (score >= 0.7) return 'Good Potential 🔥';
    if (score >= 0.4) return 'Fair Potential';
    return 'Needs Work';
  }

  @override
  Widget build(BuildContext context) {
    final pct = (score * 100).round();
    return SizedBox(
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              startDegreeOffset: -225,
              sections: [
                PieChartSectionData(
                  value: score,
                  color: _color,
                  radius: 28,
                  showTitle: false,
                ),
                PieChartSectionData(
                  value: 1 - score,
                  color: AppColors.outlineVariant,
                  radius: 28,
                  showTitle: false,
                ),
              ],
              centerSpaceRadius: 68,
              sectionsSpace: 0,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (b) => AppColors.textGradient.createShader(b),
                child: Text(
                  '$pct',
                  style: GoogleFonts.inter(
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
              Text('/100',
                  style: GoogleFonts.inter(
                      fontSize: 14, color: AppColors.outline)),
              const SizedBox(height: 4),
              Text(_label,
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      color: _color,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScoreItem {
  final String label;
  final int value;
  final Color color;
  const _ScoreItem(this.label, this.value, this.color);
}

class _ScoreCard extends StatelessWidget {
  final _ScoreItem item;
  const _ScoreCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.sm + 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.label,
              style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w500),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          const Spacer(),
          Row(
            children: [
              Text(
                '${item.value}%',
                style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: item.color),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: item.value / 100,
              backgroundColor: AppColors.outlineVariant,
              valueColor: AlwaysStoppedAnimation(item.color),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }
}

