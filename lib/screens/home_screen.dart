import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';
import '../models/product.dart';
import 'product_details_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  final String initialCategory;
  const HomeScreen({super.key, this.initialCategory = 'All'});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String _selectedCategory;
  final List<String> _categories = ['All', 'Clothing', 'Makeup', 'Accessories'];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? MockData.products
        : MockData.products.where((p) => p.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Amara Boutique', style: TextStyle(fontSize: 20)),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
          ValueListenableBuilder<List<CartItem>>(
            valueListenable: MockData.cartNotifier,
            builder: (context, items, _) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                    },
                  ),
                  if (items.isNotEmpty)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                        child: Text(
                          '${items.length}',
                          style: const TextStyle(color: Colors.white, fontSize: 9, fontFamily: 'Sans-Serif'),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TextField(
              decoration: InputDecoration(
                hintText: 'Search silk, lip tint, hoops...',
                prefixIcon: Icon(Icons.search, size: 20, color: AppTheme.textMuted),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = cat == _selectedCategory;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: AppTheme.primary,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.textDark,
                      fontSize: 12,
                      fontFamily: 'Sans-Serif',
                    ),
                    shape: StadiumBorder(side: BorderSide(color: isSelected ? AppTheme.primary : AppTheme.border)),
                    showCheckmark: false,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.softPink,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ATELIER EDIT',
                    style: TextStyle(fontSize: 10, letterSpacing: 1.5, color: AppTheme.primary, fontFamily: 'Sans-Serif'),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Warmth in Every Detail',
                    style: TextStyle(fontSize: 22, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(150, 38),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                    ),
                    child: const Text('Explore Collection', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Curated for You', style: TextStyle(fontSize: 18, color: AppTheme.textDark)),
                Text('View all', style: TextStyle(fontSize: 12, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
              ],
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final product = filtered[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                            child: Image.asset(
                              product.imageUrl,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(color: AppTheme.softPink),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, fontFamily: 'Sans-Serif'),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '\$${product.price.toInt()}',
                                      style: const TextStyle(fontSize: 12, color: AppTheme.textMuted, fontFamily: 'Sans-Serif'),
                                    ),
                                  ],
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  MockData.addToCart(product, product.sizes.first);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('${product.title} added to bag')),
                                  );
                                },
                                child: const Icon(Icons.add_shopping_cart_outlined, size: 18, color: AppTheme.primary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
