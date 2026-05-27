import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class FontKeyboardScreen extends StatefulWidget {
  const FontKeyboardScreen({super.key});
  @override
  State<FontKeyboardScreen> createState() => _FontKeyboardScreenState();
}

class _FontKeyboardScreenState extends State<FontKeyboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  int _selectedFont = 0;
  double _textSize = 24;
  Color _textColor = Colors.white;
  String _animation = 'None';
  Set<String> _styles = {};

  static const _scripts = ['Latin', 'తె Telugu', 'हि Hindi', 'ع Arabic', 'த Tamil'];
  static const _fonts = ['Inter', 'Poppins', 'Roboto', 'Montserrat', 'Dancing Script',
    'Playfair Display', 'Source Code Pro', 'Oswald'];
  static const _animations = ['None', 'Typewriter', 'Fade In', 'Bounce', 'Slide Up'];
  static const _styleOptions = ['B', 'I', 'S', 'O', 'G'];
  static const _colors = [Colors.white, Colors.yellow, Colors.red, Colors.green,
    AppColors.primary, AppColors.secondary, AppColors.tertiary, Colors.orange];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: _scripts.length, vsync: this);
  }

  @override
  void dispose() { _tabCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('🔤 Font Keyboard',
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.background,
      ),
      body: Column(
        children: [
          // Preview
          Container(
            height: 80,
            margin: const EdgeInsets.all(AppSizes.md),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0A10),
              borderRadius: BorderRadius.circular(AppSizes.radiusCard),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Center(
              child: Text('Your text here...',
                  style: TextStyle(fontSize: _textSize.clamp(12, 32),
                      color: _textColor, fontWeight: FontWeight.w600)),
            ),
          ),

          // Text input
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
            child: TextField(
              style: const TextStyle(color: AppColors.onSurface),
              decoration: InputDecoration(
                hintText: 'Type here...',
                filled: true, fillColor: AppColors.surfaceContainerHigh,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusCard),
                    borderSide: const BorderSide(color: AppColors.outlineVariant)),
                suffixIcon: const Icon(Icons.keyboard_rounded, color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.sm),

          // Script tabs
          TabBar(controller: _tabCtrl, isScrollable: true,
              labelColor: AppColors.primary, unselectedLabelColor: AppColors.outline,
              indicatorColor: AppColors.primaryContainer,
              tabs: _scripts.map((s) => Tab(text: s)).toList()),

          // Font grid
          SizedBox(
            height: 100,
            child: GridView.builder(
              padding: const EdgeInsets.all(AppSizes.sm),
              scrollDirection: Axis.horizontal,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 2.5,
                  crossAxisSpacing: 4, mainAxisSpacing: 4),
              itemCount: _fonts.length,
              itemBuilder: (ctx, i) {
                final sel = _selectedFont == i;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFont = i),
                  child: Container(
                    decoration: BoxDecoration(
                      color: sel ? AppColors.primaryContainer.withOpacity(0.2) : AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: sel ? AppColors.primaryContainer : AppColors.outlineVariant),
                    ),
                    child: Center(child: Text(_fonts[i],
                        style: TextStyle(fontSize: 11,
                            color: sel ? AppColors.primary : AppColors.outline))),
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
                  // Style row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _styleOptions.map((s) {
                      final sel = _styles.contains(s);
                      return GestureDetector(
                        onTap: () => setState(() => sel ? _styles.remove(s) : _styles.add(s)),
                        child: Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: sel ? AppColors.primaryContainer.withOpacity(0.3) : AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: sel ? AppColors.primaryContainer : AppColors.outlineVariant),
                          ),
                          child: Center(child: Text(s, style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700,
                              color: sel ? AppColors.primary : AppColors.outline))),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSizes.md),

                  // Size slider
                  Text('Text Size', style: GoogleFonts.inter(fontSize: 13,
                      fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                  Slider(value: _textSize, min: 12, max: 72, divisions: 12,
                      activeColor: AppColors.primaryContainer,
                      inactiveColor: AppColors.outlineVariant,
                      onChanged: (v) => setState(() => _textSize = v)),

                  // Color
                  Text('Text Color', style: GoogleFonts.inter(fontSize: 13,
                      fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                  const SizedBox(height: 6),
                  Row(children: _colors.map((c) => GestureDetector(
                    onTap: () => setState(() => _textColor = c),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      width: 28, height: 28,
                      decoration: BoxDecoration(
                        color: c, shape: BoxShape.circle,
                        border: Border.all(
                            color: _textColor == c ? Colors.white : Colors.transparent, width: 2),
                      ),
                    ),
                  )).toList()),
                  const SizedBox(height: AppSizes.md),

                  // Animation
                  Row(children: [
                    Expanded(child: Text('Animation', style: GoogleFonts.inter(fontSize: 13,
                        fontWeight: FontWeight.w600, color: AppColors.onSurface))),
                    DropdownButton<String>(
                      value: _animation,
                      dropdownColor: AppColors.surfaceContainerHigh,
                      style: const TextStyle(color: AppColors.onSurface, fontSize: 13),
                      onChanged: (v) => setState(() => _animation = v!),
                      items: _animations.map((a) => DropdownMenuItem(value: a, child: Text(a))).toList(),
                    ),
                  ]),
                  const SizedBox(height: AppSizes.lg),
                  GradientButton(label: 'Add to Video', width: double.infinity, onTap: () {}),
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
