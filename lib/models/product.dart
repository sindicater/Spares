class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String category;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final bool inStock;
  final int stockCount;
  final List<String> tags;
  final String brand;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.inStock,
    required this.stockCount,
    required this.tags,
    required this.brand,
    required this.specs,
  });

  bool get isOnSale => originalPrice != null && originalPrice! > price;

  double get discountPercent =>
      isOnSale ? ((originalPrice! - price) / originalPrice! * 100).roundToDouble() : 0;
}
