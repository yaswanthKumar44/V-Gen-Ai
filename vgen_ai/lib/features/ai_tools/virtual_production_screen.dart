import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class VirtualProductionScreen extends StatefulWidget {
  const VirtualProductionScreen({super.key});
  @override
  State<VirtualProductionScreen> createState() => _VirtualProductionScreenState();
}

class _VirtualProductionScreenState extends State<VirtualProductionScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  static const _envsMap = {
    'Wedding 💒': [
      {'name': 'Royal Palace', 'image': 'assets/images/wedding.jpg'},
      {'name': 'Grand Hall', 'image': 'assets/images/wedding.jpg'},
    ],
    'Studio 🎬': [
      {'name': 'Neon Set', 'image': 'assets/images/studio.jpg'},
      {'name': 'Broadcast Hub', 'image': 'assets/images/studio.jpg'},
    ],
    'Travel ✈️': [
      {'name': 'Paris View', 'image': 'assets/images/travel.jpg'},
      {'name': 'Tokyo Night', 'image': 'assets/images/travel.jpg'},
    ],
    'Office 💼': [
      {'name': 'Modern Loft', 'image': 'assets/images/office.jpg'},
      {'name': 'Glass Suite', 'image': 'assets/images/office.jpg'},
    ],
    'Nature 🌿': [
      {'name': 'Amazon Jungle', 'image': 'assets/images/nature.jpg'},
      {'name': 'Alpine Lake', 'image': 'assets/images/nature.jpg'},
    ],
  };

  String _selectedCategory = 'Wedding 💒';
  Map<String, String> _selectedEnvData = {
    'name': 'Royal Palace',
    'image': 'assets/images/wedding.jpg'
  };
  double _timeOfDay = 1.0;
  bool _parallax = true, _shadow = true, _lighting = true;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: _envsMap.keys.length, vsync: this);
    _tabCtrl.addListener(() {
      if (!_tabCtrl.indexIsChanging) {
        setState(() {
          _selectedCategory = _envsMap.keys.elementAt(_tabCtrl.index);
          _selectedEnvData = _envsMap[_selectedCategory]!.first;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('AI Virtual Production',
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.background,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(AppSizes.md),
            height: 190,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSizes.radiusCard),
              border: Border.all(color: AppColors.outlineVariant),
              image: DecorationImage(
                image: AssetImage(_selectedEnvData['image']!),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.2),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_selectedEnvData['name']!,
                          style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [const Shadow(blurRadius: 10, color: Colors.black)])),
                      Text(_selectedCategory,
                          style: GoogleFonts.inter(
                              fontSize: 12,
                              color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          TabBar(
            controller: _tabCtrl,
            isScrollable: true,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.outline,
            indicatorColor: AppColors.primaryContainer,
            tabs: _envsMap.keys.map((c) => Tab(text: c)).toList(),
          ),
          SizedBox(
            height: 90,
            child: ListView.separated(
              padding: const EdgeInsets.all(AppSizes.md),
              scrollDirection: Axis.horizontal,
              itemCount: _envsMap[_selectedCategory]!.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
              itemBuilder: (ctx, i) {
                final env = _envsMap[_selectedCategory]![i];
                final sel = _selectedEnvData['name'] == env['name'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedEnvData = env),
                  child: Container(
                    width: 100,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                      border: Border.all(
                        color: sel ? AppColors.primaryContainer : AppColors.outlineVariant,
                        width: sel ? 2 : 1,
                      ),
                      image: DecorationImage(
                        image: AssetImage(env['image']!),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          sel ? Colors.transparent : Colors.black54,
                          BlendMode.darken,
                        ),
                      ),
                    ),
                    alignment: Alignment.bottomCenter,
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(env['name']!,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            shadows: [const Shadow(blurRadius: 4, color: Colors.black)])),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🌅 Time of Day',
                      style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600,
                          color: AppColors.onSurface)),
                  Row(children: [
                    const Text('☀️'),
                    Expanded(child: Slider(
                      value: _timeOfDay, min: 0, max: 2, divisions: 2,
                      activeColor: AppColors.primaryContainer,
                      inactiveColor: AppColors.outlineVariant,
                      onChanged: (v) => setState(() => _timeOfDay = v),
                    )),
                    const Text('🌙'),
                  ]),
                  SwitchListTile(contentPadding: EdgeInsets.zero,
                      title: const Text('Parallax Motion Effect',
                          style: TextStyle(color: AppColors.onSurface, fontSize: 14)),
                      subtitle: const Text('Background moves with phone tilt',
                          style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
                      value: _parallax, onChanged: (v) => setState(() => _parallax = v),
                      activeColor: AppColors.primaryContainer),
                  SwitchListTile(contentPadding: EdgeInsets.zero,
                      title: const Text('Shadow & Ground Grounding',
                          style: TextStyle(color: AppColors.onSurface, fontSize: 14)),
                      subtitle: const Text('Subtle foot shadow for realism',
                          style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
                      value: _shadow, onChanged: (v) => setState(() => _shadow = v),
                      activeColor: AppColors.primaryContainer),
                  SwitchListTile(contentPadding: EdgeInsets.zero,
                      title: const Text('Lighting Match',
                          style: TextStyle(color: AppColors.onSurface, fontSize: 14)),
                      subtitle: const Text('Match lighting to background scene',
                          style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
                      value: _lighting, onChanged: (v) => setState(() => _lighting = v),
                      activeColor: AppColors.primaryContainer),
                  const SizedBox(height: AppSizes.lg),
                  GradientButton(label: 'Apply to Timeline', width: double.infinity,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Applied to timeline!'), duration: Duration(milliseconds: 500)),
                        );
                        context.pop();
                      }),
                  const SizedBox(height: AppSizes.lg),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
