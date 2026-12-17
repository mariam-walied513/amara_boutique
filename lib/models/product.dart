class Product {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final double price;
  final double rating;
  final int reviews;
  final String description;
  final String imageUrl;
  final List<String> sizes;

  const Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.description,
    required this.imageUrl,
    required this.sizes,
  });
}

class CartItem {
  final Product product;
  final String selectedSize;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedSize,
    this.quantity = 1,
  });
}
