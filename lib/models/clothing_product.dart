class ClothingProduct {
  const ClothingProduct({
    required this.name,
    required this.brand,
    required this.price,
    required this.size,
    required this.category,
    required this.condition,
    required this.description,
  });

  final String name;
  final String brand;
  final double price;
  final String size;
  final String category;
  final String condition;
  final String description;

  Map<String, dynamic> toMap() => {
    'name': name,
    'brand': brand,
    'price': price,
    'size': size,
    'category': category,
    'condition': condition,
    'description': description,
  };

  factory ClothingProduct.fromMap(Map<String, dynamic> map) {
    final rawPrice = map['price'];
    return ClothingProduct(
      name: map['name'] as String? ?? '',
      brand: map['brand'] as String? ?? '',
      price: rawPrice is num ? rawPrice.toDouble() : 0,
      size: map['size'] as String? ?? '',
      category: map['category'] as String? ?? '',
      condition: map['condition'] as String? ?? '',
      description: map['description'] as String? ?? '',
    );
  }
}
