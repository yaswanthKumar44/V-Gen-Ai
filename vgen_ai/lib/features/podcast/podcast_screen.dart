import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class PodcastScreen extends StatefulWidget {
  const PodcastScreen({super.key});
  @override
  State<PodcastScreen> createState() => _PodcastScreenState();
}

class _PodcastScreenState extends State<PodcastScreen>
    with SingleTickerProviderStateMixin {
  bool _isRecording = false;
  bool _isPaused = false;
  int _selectedProfile = 0;
  late AnimationController _pulseCtrl;

  static const _profiles = ['Teacher', 'Creator', 'Student', 'Business'];
  static const _episodes = [
    _Episode('Ep 1 — AI Trends 2025', '24:30', '2025-04-28'),
    _Episode('Ep 2 — Telugu Creator Tips', '18:15', '2025-04-25'),
    _Episode('Ep 3 — Business Shorts Guide', '31:00', '2025-04-20'),
  ];

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
  }

  @override
  void dispose() { _pulseCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('🎙️ Podcast Studio',
            style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile selector
            Text('Profile Type', style: GoogleFonts.inter(fontSize: 14,
                fontWeight: FontWeight.w600, color: AppColors.onSurface)),
            const SizedBox(height: AppSizes.sm),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _profiles.length,
                separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
                itemBuilder: (ctx, i) {
                  final sel = _selectedProfile == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedProfile = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.sm),
                      decoration: BoxDecoration(
                        gradient: sel ? AppColors.aiPulse : null,
                        color: sel ? null : AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                        border: Border.all(color: sel ? Colors.transparent : AppColors.outlineVariant),
                        boxShadow: sel ? AppColors.glowShadow() : null,
                      ),
                      child: Text(_profiles[i], style: GoogleFonts.inter(
                          fontSize: 13, color: sel ? Colors.white : AppColors.outline,
                          fontWeight: sel ? FontWeight.w600 : FontWeight.w400)),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSizes.xl),

            // Record panel
            Center(
              child: Column(
                children: [
                  // Record button
                  AnimatedBuilder(
                    animation: _pulseCtrl,
                    builder: (_, __) => Transform.scale(
                      scale: _isRecording ? 1.0 + _pulseCtrl.value * 0.08 : 1.0,
                      child: GestureDetector(
                        onTap: () => setState(() {
                          _isRecording = !_isRecording;
                          if (!_isRecording) _isPaused = false;
                        }),
                        child: Container(
                          width: 80, height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _isRecording ? Colors.red : AppColors.surfaceContainerHigh,
                            boxShadow: _isRecording
                                ? [BoxShadow(color: Colors.red.withOpacity(0.3), blurRadius: 20, spreadRadius: 5)]
                                : null,
                            border: Border.all(color: _isRecording ? Colors.red : AppColors.outlineVariant, width: 2),
                          ),
                          child: Icon(_isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                              color: Colors.white, size: 36),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  // Waveform placeholder
                  Container(
                    height: 50, margin: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      ...List.generate(30, (i) => AnimatedContainer(
                        duration: Duration(milliseconds: 100 + i * 20),
                        margin: const EdgeInsets.symmetric(horizontal: 1),
                        width: 3,
                        height: _isRecording ? (10 + (i % 5) * 8).toDouble() : 4,
                        decoration: BoxDecoration(
                          color: _isRecording ? AppColors.primaryContainer : AppColors.outlineVariant,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      )),
                    ]),
                  ),
                  const SizedBox(height: AppSizes.md),
                  Text(_isRecording ? '🔴 Recording...' : '00:00 / 60:00',
                      style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500,
                          color: _isRecording ? Colors.red : AppColors.onSurface,
                          fontFeatures: [const FontFeature.tabularFigures()])),
                  const SizedBox(height: AppSizes.md),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    _TransBtn(Icons.replay_5_rounded, () {}),
                    const SizedBox(width: AppSizes.md),
                    _TransBtn(_isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                        () => setState(() => _isPaused = !_isPaused)),
                    const SizedBox(width: AppSizes.md),
                    _TransBtn(Icons.forward_5_rounded, () {}),
                    const SizedBox(width: AppSizes.md),
                    GestureDetector(
                      onTap: () => setState(() { _isRecording = false; _isPaused = false; }),
                      child: Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: Colors.red.withOpacity(0.15),
                            shape: BoxShape.circle, border: Border.all(color: Colors.red.withOpacity(0.4))),
                        child: const Icon(Icons.stop_circle_rounded, color: Colors.red, size: 24),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.xl),

            // Edit tools
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _EditBtn('🔇 Noise\nRemove'),
              _EditBtn('📊 Normalize'),
              _EditBtn('🎵 Add\nIntro'),
              _EditBtn('📤 Export\nVideo'),
            ]),
            const SizedBox(height: AppSizes.xl),

            Text('Saved Episodes', style: GoogleFonts.inter(fontSize: 16,
                fontWeight: FontWeight.w600, color: AppColors.onSurface)),
            const SizedBox(height: AppSizes.md),
            ..._episodes.map((e) => _EpisodeCard(episode: e)),
          ],
        ),
      ),
    );
  }
}

class _TransBtn extends StatelessWidget {
  final IconData icon; final VoidCallback onTap;
  const _TransBtn(this.icon, this.onTap);
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(width: 40, height: 40,
        decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
            shape: BoxShape.circle, border: Border.all(color: AppColors.outlineVariant)),
        child: Icon(icon, color: AppColors.onSurface, size: 20)),
  );
}

class _EditBtn extends StatelessWidget {
  final String label;
  const _EditBtn(this.label);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant)),
    child: Text(label, textAlign: TextAlign.center,
        style: GoogleFonts.inter(fontSize: 11, color: AppColors.onSurfaceVariant)),
  );
}

class _Episode {
  final String title, duration, date;
  const _Episode(this.title, this.duration, this.date);
}

class _EpisodeCard extends StatelessWidget {
  final _Episode episode;
  const _EpisodeCard({required this.episode});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: AppSizes.sm),
    padding: const EdgeInsets.all(AppSizes.md),
    decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant)),
    child: Row(children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(
          color: AppColors.primaryContainer.withOpacity(0.2), shape: BoxShape.circle),
          child: const Icon(Icons.mic_rounded, color: AppColors.primary, size: 20)),
      const SizedBox(width: AppSizes.md),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(episode.title, style: GoogleFonts.inter(fontSize: 13,
            fontWeight: FontWeight.w600, color: AppColors.onSurface)),
        Text('${episode.duration} • ${episode.date}',
            style: GoogleFonts.inter(fontSize: 11, color: AppColors.outline)),
      ])),
      IconButton(icon: const Icon(Icons.play_circle_filled_rounded,
          color: AppColors.primaryContainer, size: 32), onPressed: () {}),
    ]),
  );
}
