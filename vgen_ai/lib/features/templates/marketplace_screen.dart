import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/gradient_button.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  static final _items = [
    _MarketItem('Neon Wedding Pack', '⭐4.9', '₹99', '1.2K sales'),
    _MarketItem('Business Shorts 60s', '⭐4.7', '₹49', '856 sales'),
    _MarketItem('Gaming Intro Pack', '⭐4.8', '₹79', '2.1K sales'),
    _MarketItem('Vlog Travel Template', '⭐4.6', '₹69', '432 sales'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('🛒 Template Marketplace',
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.background,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Sell +', style: TextStyle(color: AppColors.primaryContainer)),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppSizes.md),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: AppSizes.md,
          mainAxisSpacing: AppSizes.md, childAspectRatio: 0.7,
        ),
        itemCount: _items.length,
        itemBuilder: (ctx, i) => _MarketCard(item: _items[i]),
      ),
    );
  }
}

class _MarketItem { final String name, rating, price, sales;
  _MarketItem(this.name, this.rating, this.price, this.sales); }

class _MarketCard extends StatelessWidget {
  final _MarketItem item;
  const _MarketCard({required this.item});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.outlineVariant)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryContainer.withOpacity(0.1),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppSizes.radiusCard)),
        ),
        child: const Center(child: Text('🎬', style: TextStyle(fontSize: 36))),
      )),
      Padding(
        padding: const EdgeInsets.all(AppSizes.sm),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(item.name, style: GoogleFonts.inter(fontSize: 12,
              fontWeight: FontWeight.w600, color: AppColors.onSurface), maxLines: 1),
          const SizedBox(height: 2),
          Row(children: [
            Text(item.rating, style: const TextStyle(fontSize: 11, color: AppColors.outline)),
            const SizedBox(width: 4),
            Text(item.sales, style: const TextStyle(fontSize: 11, color: AppColors.outline)),
          ]),
          const SizedBox(height: 4),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(item.price, style: GoogleFonts.inter(fontSize: 14,
                fontWeight: FontWeight.w700, color: AppColors.primary)),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(gradient: AppColors.aiPulse,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: AppColors.glowShadow()),
                child: const Text('Buy', style: TextStyle(fontSize: 11,
                    color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ),
          ]),
        ]),
      ),
    ]),
  );
}
