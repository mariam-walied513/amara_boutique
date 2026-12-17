import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/product.dart';
import '../data/mock_data.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late String _selectedSize;
  int _selectedShade = 0;
  final List<Color> _shades = const [
    Color(0xFFC99B9D),
    Color(0xFFDCC3BC),
    Color(0xFF6E2C3B),
    Color(0xFFF3EAE7),
  ];

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.product.sizes.first;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Amara Beauty'),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                p.imageUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(height: 300, color: AppTheme.softPink),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('CLEAN BEAUTY · LIMITED', style: TextStyle(fontSize: 10, letterSpacing: 1.3, color: AppTheme.primary, fontFamily: 'Sans-Serif')),
                Text('★ ${p.rating} (${p.reviews})', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(p.title, style: const TextStyle(fontSize: 22, color: AppTheme.textDark))),
                Text('\$${p.price.toInt()}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
              ],
            ),
            const SizedBox(height: 10),
            Text(p.description, style: const TextStyle(color: AppTheme.textMuted, height: 1.5, fontFamily: 'Sans-Serif')),
            const SizedBox(height: 20),
            const Text('Shade', style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
            const SizedBox(height: 10),
            Row(
              children: List.generate(_shades.length, (index) {
                final isSelected = _selectedShade == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedShade = index),
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: isSelected ? AppTheme.primary : Colors.transparent, width: 1.5),
                    ),
                    child: CircleAvatar(radius: 14, backgroundColor: _shades[index]),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            const Text('Size', style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: p.sizes.map((size) {
                final selected = size == _selectedSize;
                return ChoiceChip(
                  label: Text(size),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedSize = size),
                  selectedColor: AppTheme.primary,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(color: selected ? Colors.white : AppTheme.textDark, fontSize: 12, fontFamily: 'Sans-Serif'),
                  shape: StadiumBorder(side: BorderSide(color: selected ? AppTheme.primary : AppTheme.border)),
                  showCheckmark: false,
                );
              }).toList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppTheme.border)),
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total', style: TextStyle(fontSize: 11, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                Text('\$${p.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  MockData.addToCart(p, _selectedSize);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${p.title} added to bag')),
                  );
                },
                icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                label: const Text('Add to Bag'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
