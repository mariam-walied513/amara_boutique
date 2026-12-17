import 'package:flutter/foundation.dart';
import '../models/product.dart';

class MockData {
  static const List<Product> products = [
    Product(
      id: '1',
      title: 'Satin Skirt',
      subtitle: 'Champagne · Size S',
      category: 'Clothing',
      price: 185,
      rating: 4.8,
      reviews: 94,
      description: 'Graceful champagne satin midi skirt tailored for effortless drape and timeless elegance.',
      imageUrl: 'assets/images/satain.png',
      sizes: ['XS', 'S', 'M', 'L'],
    ),
    Product(
      id: '2',
      title: 'Velvet Rose Lip Elixir',
      subtitle: '01 Rose Petal · 5.5ml',
      category: 'Makeup',
      price: 38,
      rating: 4.9,
      reviews: 128,
      description: 'A weightless, buildable lip and cheek tint infused with damask rose oil and squalane for a soft-focus satin finish.',
      imageUrl: 'assets/images/gloss.png',
      sizes: ['3.5ml Travel', '5.5ml Full', 'Beauty Duo'],
    ),
    Product(
      id: '3',
      title: 'Pearl Drop Hoops',
      subtitle: '18k Rose Gold',
      category: 'Accessories',
      price: 120,
      rating: 4.9,
      reviews: 76,
      description: 'Delicate 18k rose gold plated hoops finished with luminous freshwater pearls.',
      imageUrl: 'assets/images/ring.png',
      sizes: ['Standard', 'Petite'],
    ),
    Product(
      id: '4',
      title: 'Cashmere Cardigan',
      subtitle: 'Warm Sand · Relaxed Fit',
      category: 'Clothing',
      price: 240,
      rating: 4.7,
      reviews: 52,
      description: 'Ultra-soft pure cashmere cardigan designed for layering in every season.',
      imageUrl: 'assets/images/cardy.png',
      sizes: ['XS', 'S', 'M', 'L'],
    ),
  ];

  static final ValueNotifier<List<CartItem>> cartNotifier = ValueNotifier<List<CartItem>>([
    CartItem(product: products[0], selectedSize: 'S', quantity: 1),
    CartItem(product: products[1], selectedSize: '5.5ml Full', quantity: 1),
    CartItem(product: products[2], selectedSize: 'Standard', quantity: 1),
  ]);

  static void addToCart(Product product, String size) {
    final current = List<CartItem>.from(cartNotifier.value);
    final index = current.indexWhere((e) => e.product.id == product.id && e.selectedSize == size);
    if (index != -1) {
      current[index].quantity++;
    } else {
      current.add(CartItem(product: product, selectedSize: size));
    }
    cartNotifier.value = current;
  }

  static void removeFromCart(int index) {
    final current = List<CartItem>.from(cartNotifier.value);
    current.removeAt(index);
    cartNotifier.value = current;
  }

  static void updateQuantity(int index, int delta) {
    final current = List<CartItem>.from(cartNotifier.value);
    final newQty = current[index].quantity + delta;
    if (newQty > 0) {
      current[index].quantity = newQty;
    } else {
      current.removeAt(index);
    }
    cartNotifier.value = current;
  }
}
