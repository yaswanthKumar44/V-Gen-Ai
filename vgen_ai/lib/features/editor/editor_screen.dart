import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';
import '../../core/widgets/common_video_player.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});
  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> with SingleTickerProviderStateMixin {
  bool _isPlaying = false;
  double _position = 0.0;
  int _selectedTool = -1;
  late AnimationController _playheadCtrl;

  @override
  void initState() {
    super.initState();
    _playheadCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 10));
    _playheadCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _playheadCtrl.dispose();
    super.dispose();
  }

  static const _tools = [
    {'icon': Icons.content_cut_rounded, 'label': 'Split'},
    {'icon': Icons.swap_horiz_rounded, 'label': 'Trim'},
    {'icon': Icons.speed_rounded, 'label': 'Speed'},
    {'icon': Icons.replay_rounded, 'label': 'Reverse'},
    {'icon': Icons.auto_awesome_motion_rounded, 'label': 'FX'},
    {'icon': Icons.palette_rounded, 'label': 'Filter'},
    {'icon': Icons.text_fields_rounded, 'label': 'Text'},
    {'icon': Icons.emoji_emotions_rounded, 'label': 'Stickers'},
  ];

  static const _tracks = [
    _Track('VIDEO', AppColors.primaryContainer, 0.6),
    _Track('AUDIO', AppColors.secondaryContainer, 0.4),
    _Track('TEXT', Color(0xFF9C27B0), 0.2),
    _Track('FX', AppColors.tertiary, 0.3),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            _buildVideoPreview(),
            _buildToolbar(context),
            if (_selectedTool != -1 && _selectedTool < _tools.length) _buildToolPanel(),
            Expanded(child: _buildTimeline()),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.sm),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: AppColors.onSurface),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  backgroundColor: AppColors.surfaceContainerHigh,
                  title: const Text('Discard changes?',
                      style: TextStyle(color: AppColors.onSurface)),
                  content: const Text('Your unsaved progress will be lost.',
                      style: TextStyle(color: AppColors.onSurfaceVariant)),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Keep Editing')),
                    TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          context.pop();
                        },
                        child: const Text('Discard',
                            style: TextStyle(color: AppColors.error))),
                  ],
                ),
              );
            },
          ),
          Expanded(
            child: Text('New Project',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface)),
          ),
          GradientButton(
            label: 'Export',
            onTap: () => context.push('/export'),
            height: 36,
            fontSize: 13,
          ),
          const SizedBox(width: AppSizes.sm),
        ],
      ),
    );
  }

  Widget _buildVideoPreview() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSizes.md),
      height: 200,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A10),
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Stack(
        children: [
          // Video placeholder
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusCard),
              child: const CommonVideoPlayer(
                assetPath: 'assets/videos/sample_video.mp4',
              ),
            ),
          ),
          // Play/pause overlay
          GestureDetector(
            onTap: () => setState(() => _isPlaying = !_isPlaying),
            child: Container(color: Colors.transparent),
          ),
          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.md, vertical: AppSizes.sm),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black87, Colors.transparent],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(AppSizes.radiusCard),
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(Icons.replay_5_rounded,
                        color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: AppSizes.md),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isPlaying = !_isPlaying;
                        if (_isPlaying) {
                          _playheadCtrl.repeat();
                        } else {
                          _playheadCtrl.stop();
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColors.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSizes.md),
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(Icons.forward_5_rounded,
                        color: Colors.white, size: 20),
                  ),
                  const Spacer(),
                  Text(
                    '00:00 / 01:30',
                    style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(BuildContext context) {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(vertical: AppSizes.sm),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
        scrollDirection: Axis.horizontal,
        itemCount: _tools.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
        itemBuilder: (ctx, i) {
          // AI Tools button at the end
          if (i == _tools.length) {
            return GestureDetector(
              onTap: () => _showAiToolsSheet(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.md, vertical: AppSizes.sm),
                decoration: BoxDecoration(
                  gradient: AppColors.aiPulse,
                  borderRadius: BorderRadius.circular(AppSizes.sm),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.tertiary.withOpacity(0.3),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.auto_awesome_rounded,
                        color: Colors.white, size: 20),
                    Text('AI Tools',
                        style: GoogleFonts.inter(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            );
          }
          final t = _tools[i];
          final selected = _selectedTool == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedTool = selected ? -1 : i),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.md, vertical: AppSizes.sm),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primaryContainer.withOpacity(0.2)
                    : AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(AppSizes.sm),
                border: Border.all(
                  color: selected
                      ? AppColors.primaryContainer
                      : AppColors.outlineVariant,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(t['icon'] as IconData,
                      color: selected ? AppColors.primary : AppColors.outline,
                      size: 20),
                  Text(t['label'] as String,
                      style: GoogleFonts.inter(
                          fontSize: 10,
                          color: selected
                              ? AppColors.primary
                              : AppColors.outline)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildToolPanel() {
    final tool = _tools[_selectedTool];
    Widget content;
    switch (tool['label']) {
      case 'Speed':
        content = Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Playback Speed', style: GoogleFonts.inter(color: AppColors.onSurface, fontSize: 12)),
            Slider(value: 1.0, min: 0.1, max: 10.0, onChanged: (v) {}, activeColor: AppColors.primaryContainer),
          ],
        );
        break;
      case 'Filter':
        content = ListView(
          scrollDirection: Axis.horizontal,
          children: List.generate(5, (i) => Container(
            width: 60, margin: const EdgeInsets.only(right: 8),
            color: AppColors.surfaceContainerHighest,
            child: Center(child: Text('F${i+1}', style: const TextStyle(color: AppColors.onSurface))),
          )),
        );
        break;
      case 'Text':
        content = Center(
          child: GradientButton(label: 'Add Text Box', onTap: () {}, height: 36),
        );
        break;
      default:
        content = Center(
          child: Text('Adjust ${tool['label']} Settings', style: const TextStyle(color: AppColors.outline)),
        );
    }

    return Container(
      height: 80,
      padding: const EdgeInsets.all(AppSizes.sm),
      color: AppColors.surfaceContainerLowest,
      child: content,
    );
  }

  Widget _buildTimeline() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: const Border(
            top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Column(
        children: [
          // Time ruler
          Container(
            height: 24,
            color: AppColors.surfaceContainerLow,
            child: Row(
              children: List.generate(
                8,
                (i) => Expanded(
                  child: Center(
                    child: Text(
                      '${i * 5}s',
                      style: const TextStyle(
                          fontSize: 10, color: AppColors.outline),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Tracks
          Expanded(
            child: Stack(
              children: [
                ListView.builder(
                  itemCount: _tracks.length,
                  itemBuilder: (ctx, i) => _buildTrack(_tracks[i], i),
                ),
                // Playhead
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.2 + (_playheadCtrl.value * MediaQuery.of(context).size.width * 0.6),
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 2,
                    color: Colors.red.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrack(_Track track, int index) {
    return Container(
      height: 44,
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          // Track label
          Container(
            width: 56,
            alignment: Alignment.center,
            color: AppColors.surfaceContainerHigh,
            child: Text(
              track.label,
              style: TextStyle(
                  fontSize: 9,
                  color: track.color,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5),
            ),
          ),
          // Clip area
          Expanded(
            child: Stack(
              children: [
                Container(color: AppColors.surfaceContainerLowest),
                Positioned(
                  left: 10.0 + index * 5,
                  top: 4,
                  right: 60.0 + index * 20,
                  bottom: 4,
                  child: Container(
                    decoration: BoxDecoration(
                      color: track.color.withOpacity(track.opacity),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          color: track.color.withOpacity(0.5)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      track.label,
                      style: const TextStyle(
                          fontSize: 9, color: Colors.white70),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAiToolsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.92,
        builder: (_, ctrl) => _AiToolsSheet(controller: ctrl),
      ),
    );
  }
}

class _Track {
  final String label;
  final Color color;
  final double opacity;
  const _Track(this.label, this.color, this.opacity);
}

class _AiToolsSheet extends StatelessWidget {
  final ScrollController controller;
  const _AiToolsSheet({required this.controller});

  static final _aiTools = [
    _AiTool('🎙️ Audio Denoise', 'Remove background noise instantly', '/ai-tools', false),
    _AiTool('📝 Auto Captions', 'Generate subtitles in Telugu, Hindi, English', '/captions', false),
    _AiTool('💡 AI Prompts', 'Get content ideas based on trends', '/ai-tools', false),
    _AiTool('🔮 Viral Prediction', "Score your video's viral potential", '/viral', true),
    _AiTool('🌄 AI Virtual Production', 'Replace backgrounds cinematically', '/virtual-production', true),
    _AiTool('✂️ AI Subject Segmentation', 'Auto-detect & isolate subject', '/segmentation', true),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: ListView(
        controller: controller,
        padding: const EdgeInsets.all(AppSizes.lg),
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.lg),
          Text('✨ AI Features',
              style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface)),
          const SizedBox(height: AppSizes.md),
          ..._aiTools.map((tool) => _AiToolCard(tool: tool)),
        ],
      ),
    );
  }
}

class _AiTool {
  final String title, subtitle, route;
  final bool isPro;
  _AiTool(this.title, this.subtitle, this.route, this.isPro);
}

class _AiToolCard extends StatelessWidget {
  final _AiTool tool;
  const _AiToolCard({required this.tool});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.sm),
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(tool.title,
                        style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface)),
                    const SizedBox(width: AppSizes.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: tool.isPro
                            ? AppColors.secondaryContainer.withOpacity(0.3)
                            : AppColors.tertiary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tool.isPro ? 'PRO' : 'FREE',
                        style: TextStyle(
                          fontSize: 10,
                          color: tool.isPro
                              ? AppColors.secondary
                              : AppColors.tertiary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(tool.subtitle,
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          GradientButton(
            label: 'Try',
            onTap: () {
              Navigator.pop(context);
              context.push(tool.route);
            },
            height: 32,
            fontSize: 12,
          ),
        ],
      ),
    );
  }
}
