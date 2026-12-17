import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';
import '../models/product.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Bag')),
      body: ValueListenableBuilder<List<CartItem>>(
        valueListenable: MockData.cartNotifier,
        builder: (context, items, _) {
          final subtotal = items.fold<double>(0, (sum, e) => sum + e.product.price * e.quantity);

          if (items.isEmpty) {
            return const Center(
              child: Text('Your shopping bag is empty.', style: TextStyle(color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: AppTheme.softPink,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.local_shipping_outlined, size: 18, color: AppTheme.primary),
                          SizedBox(width: 8),
                          Text('Complimentary express shipping unlocked.', style: TextStyle(fontSize: 12, fontFamily: 'Sans-Serif')),
                        ],
                      ),
                    ),
                    ...List.generate(items.length, (index) {
                      final item = items[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                item.product.imageUrl,
                                width: 68,
                                height: 68,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(width: 68, height: 68, color: AppTheme.softPink),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(item.product.title, style: const TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
                                      GestureDetector(
                                        onTap: () => MockData.removeFromCart(index),
                                        child: const Icon(Icons.close, size: 16, color: AppTheme.textMuted),
                                      ),
                                    ],
                                  ),
                                  Text(item.selectedSize, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('\$${item.product.price.toInt()}', style: const TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
                                      Row(
                                        children: [
                                          _QtyBtn(icon: Icons.remove, onTap: () => MockData.updateQuantity(index, -1)),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 10),
                                            child: Text('${item.quantity}', style: const TextStyle(fontFamily: 'Sans-Serif')),
                                          ),
                                          _QtyBtn(icon: Icons.add, onTap: () => MockData.updateQuantity(index, 1)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: AppTheme.border)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Subtotal', style: TextStyle(color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                        Text('\$${subtotal.toStringAsFixed(2)}', style: const TextStyle(fontFamily: 'Sans-Serif')),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Express Shipping', style: TextStyle(color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                        Text('Complimentary', style: TextStyle(color: AppTheme.primary, fontFamily: 'Sans-Serif')),
                      ],
                    ),
                    const Divider(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
                        Text('\$${subtotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif')),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Order placed successfully!')),
                        );
                      },
                      child: const Text('Proceed to Checkout'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 14),
      ),
    );
  }
}
