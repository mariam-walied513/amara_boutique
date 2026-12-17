import 'package:flutter/material.dart';
import '../theme.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      ('48 PIECES', 'Clothing', 'Satin skirt, cashmere knits & tailoring'),
      ('24 SHADES', 'Makeup', 'Velvet lip tints, luminizers & balms'),
      ('32 PIECES', 'Accessories', 'Rose gold hoops, pearls & silk scarves'),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Amara Boutique', style: TextStyle(fontSize: 20)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('COLLECTIONS', style: TextStyle(fontSize: 10, letterSpacing: 1.5, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
            const SizedBox(height: 4),
            const Text('Shop by Category', style: TextStyle(fontSize: 24, color: AppTheme.textDark)),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Find dresses, lip tints, jewelry...',
                prefixIcon: Icon(Icons.search, size: 20, color: AppTheme.textMuted),
              ),
            ),
            const SizedBox(height: 20),
            ...categories.map((c) => Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.$1, style: const TextStyle(fontSize: 10, color: AppTheme.primary, letterSpacing: 1.2, fontFamily: 'Sans-Serif')),
                        const SizedBox(height: 4),
                        Text(c.$2, style: const TextStyle(fontSize: 19, color: AppTheme.textDark)),
                        const SizedBox(height: 4),
                        Text(c.$3, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                      ],
                    ),
                  ),
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: AppTheme.softPink,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.primary),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 10),
            const Text('Curated Edits', style: TextStyle(fontSize: 17, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.softPink,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.auto_awesome_outlined, color: AppTheme.primary, size: 20),
                        SizedBox(height: 8),
                        Text('New Arrivals', style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
                        Text('18 fresh pieces', style: TextStyle(fontSize: 11, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.softPink,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.card_giftcard, color: AppTheme.primary, size: 20),
                        SizedBox(height: 8),
                        Text('Gift Sets', style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
                        Text('Wrapped in silk', style: TextStyle(fontSize: 11, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
