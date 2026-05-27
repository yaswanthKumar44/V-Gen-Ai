import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final _templates = [
    {'name': 'Neon Pulse Matrix', 'uses': '1.2M', 'color': AppColors.primaryContainer, 'imageUrl': 'assets/images/neon.jpg'},
    {'name': 'Synthwave Dream', 'uses': '890K', 'color': AppColors.secondaryContainer, 'imageUrl': 'assets/images/neon.jpg'},
    {'name': 'Cybernetic Vision', 'uses': '540K', 'color': AppColors.tertiary, 'imageUrl': 'assets/images/neon.jpg'},
    {'name': 'Hyper Tunnel', 'uses': '312K', 'color': AppColors.primaryContainer, 'imageUrl': 'assets/images/office.jpg'},
  ];

  static final _topics = [
    '🤖 AI Art', '🎬 Cinematic', '📱 Vlog',
    '✨ Anime Style', '🌆 Cyberpunk', '💒 Wedding',
  ];

  static final _hashtags = [
    '#ViralReels', '#TeluguCreator', '#AIVideo',
    '#Trending', '#SmallBusiness', '#Creator',
  ];

  static final _quickActions = [
    {'icon': Icons.mic_rounded, 'title': '🎙 Audio Denoise', 'sub': 'Remove noise', 'route': '/ai-tools', 'img': 'assets/images/studio.jpg'},
    {'icon': Icons.closed_caption_rounded, 'title': '📝 Auto Captions', 'sub': 'Generate subs', 'route': '/captions', 'img': 'assets/images/studio.jpg'},
    {'icon': Icons.analytics_rounded, 'title': '🔮 Viral Score', 'sub': 'Check potential', 'route': '/viral', 'img': 'assets/images/neon.jpg'},
    {'icon': Icons.landscape_rounded, 'title': '🌄 Virtual BG', 'sub': 'Replace bg', 'route': '/virtual-production', 'img': 'assets/images/nature.jpg'},
  ];

  static final _myProjects = [
    {'name': 'Campus Vlog Edit', 'date': '2 hours ago', 'img': 'assets/images/office.jpg'},
    {'name': 'Wedding Highlight', 'date': 'Yesterday', 'img': 'assets/images/wedding.jpg'},
    {'name': 'Travel Reel 2024', 'date': '3 days ago', 'img': 'assets/images/travel.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                AppSizes.screenMargin, 0, AppSizes.screenMargin, 120),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSizes.xl),
                _buildSection('🔥 Weekly Trending Templates', _buildTemplatesRow(context)),
                const SizedBox(height: AppSizes.xl),
                _buildSection('📁 My Projects', _buildMyProjectsRow(context)),
                const SizedBox(height: AppSizes.xl),
                _buildSection('📈 Trending Topics This Week', _buildTopicsRow(context)),
                const SizedBox(height: AppSizes.xl),
                _buildSection('# Trending Hashtags', _buildHashtagsWrap(context)),
                const SizedBox(height: AppSizes.xl),
                _buildSection('✨ Quick AI Actions', _buildQuickActions(context)),
                const SizedBox(height: AppSizes.xl),
                _buildProBanner(context),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      pinned: false,
      backgroundColor: Colors.transparent,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            color: const Color(0xCC0E0E13),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.md, vertical: AppSizes.sm),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu_rounded,
                          color: AppColors.onSurface),
                      onPressed: () {},
                    ),
                    Expanded(
                      child: Center(
                        child: ShaderMask(
                          shaderCallback: (b) =>
                              AppColors.textGradient.createShader(b),
                          child: Text(
                            'V-GEN AI',
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              fontStyle: FontStyle.italic,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.search_rounded,
                          color: AppColors.onSurface),
                      onPressed: () {
                        showSearch(context: context, delegate: _VGenSearchDelegate());
                      },
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.notifications_none_rounded,
                              color: AppColors.onSurface),
                          onPressed: () => context.push('/notifications'),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryContainer,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => context.push('/profile'),
                      child: const CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.surfaceContainerHigh,
                        backgroundImage: AssetImage('assets/images/studio.jpg'),
                      ),
                    ),
                    const SizedBox(width: AppSizes.sm),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      expandedHeight: 64,
      collapsedHeight: 64,
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurface,
            letterSpacing: -0.01,
          ),
        ),
        const SizedBox(height: AppSizes.md),
        content,
      ],
    );
  }

  Widget _buildTemplatesRow(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _templates.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.md),
        itemBuilder: (ctx, i) {
          final t = _templates[i];
          return GestureDetector(
            onTap: () => context.push('/editor'),
            child: Container(
              width: 135,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                border: Border.all(
                  color: AppColors.outlineVariant,
                ),
              ),
              child: Stack(
                children: [
                  // Thumbnail placeholder
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            t['imageUrl'] as String,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              color: (t['color'] as Color).withOpacity(0.3),
                              child: const Icon(Icons.image_not_supported, color: AppColors.outline),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  const Color(0xFF0E0E13).withOpacity(0.8),
                                ],
                              ),
                            ),
                          ),
                          Center(
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 24),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Trending badge
                  Positioned(
                    top: AppSizes.sm,
                    left: AppSizes.sm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text('🔥 Trending',
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                  // Bottom info
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(AppSizes.sm),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Color(0xFF0E0E13), Colors.transparent],
                        ),
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(AppSizes.radiusCard),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.play_arrow_rounded,
                                  size: 14, color: AppColors.primary),
                              const SizedBox(width: 2),
                              Text(
                                '${t['uses']} uses',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            t['name'] as String,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.onSurface,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMyProjectsRow(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _myProjects.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.md),
        itemBuilder: (ctx, i) {
          final p = _myProjects[i];
          return GestureDetector(
            onTap: () => context.push('/editor'),
            child: Container(
              width: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(AppSizes.radiusCard)),
                      child: Image.asset(p['img']!, fit: BoxFit.cover, width: double.infinity),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p['name']!, 
                          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.onSurface),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(p['date']!, 
                          style: GoogleFonts.inter(fontSize: 9, color: AppColors.onSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopicsRow(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _topics.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
        itemBuilder: (ctx, i) => GestureDetector(
          onTap: () => context.push('/trending'),
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md, vertical: AppSizes.sm),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSizes.radiusFull),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Text(
              _topics[i],
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHashtagsWrap(BuildContext context) {
    return Wrap(
      spacing: AppSizes.sm,
      runSpacing: AppSizes.sm,
      children: _hashtags.map((tag) {
        return GestureDetector(
          onTap: () {
            Clipboard.setData(ClipboardData(text: tag));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$tag copied!'),
                backgroundColor: AppColors.surfaceContainerHigh,
                duration: const Duration(seconds: 1),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.sm + 2, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSizes.radiusChip),
              border: Border.all(
                  color: AppColors.primaryContainer.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  tag,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.copy_rounded,
                    size: 12, color: AppColors.outline),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSizes.md,
        mainAxisSpacing: AppSizes.md,
        childAspectRatio: 1.4,
      ),
      itemCount: _quickActions.length,
      itemBuilder: (ctx, i) {
        final a = _quickActions[i];
        return GestureDetector(
          onTap: () => context.push(a['route'] as String),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSizes.radiusCard),
              border: Border.all(color: AppColors.outlineVariant),
              image: DecorationImage(
                image: AssetImage(a['img'] as String),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.6), BlendMode.darken),
              ),
            ),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black54, Colors.transparent, Colors.black87],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(a['icon'] as IconData,
                          color: Colors.white, size: 24),
                      const Spacer(),
                      Text(
                        a['title'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        a['sub'] as String,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryContainer.withOpacity(0.2),
            AppColors.secondaryContainer.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(
            color: AppColors.primaryContainer.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('💎 Unlock All AI Tools',
                    style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onSurface)),
                const SizedBox(height: 4),
                Text('₹199/month — Made for creators',
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          GradientButton(
            label: 'Upgrade',
            onTap: () => context.push('/pricing'),
            height: 36,
            fontSize: 13,
          ),
        ],
      ),
    );
  }
}

class _VGenSearchDelegate extends SearchDelegate<String> {
  @override
  ThemeData appBarTheme(BuildContext context) {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surfaceContainerLow,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.white54),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: Center(
        child: Text('No results found for "$query"', style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = ['Trending Templates', 'Wedding Templates', 'Audio Denoise', 'Auto Captions']
        .where((s) => s.toLowerCase().contains(query.toLowerCase())).toList();
    
    return Container(
      color: AppColors.background,
      child: ListView.builder(
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.search, color: Colors.white54),
            title: Text(suggestions[index], style: const TextStyle(color: Colors.white)),
            onTap: () {
              query = suggestions[index];
              showResults(context);
            },
          );
        },
      ),
    );
  }
}

