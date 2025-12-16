class Product {
  final String id;
  final String name;
  final String category; // Equipment or Supplements
  final String brand;
  final double price;
  final double rating;
  final int stock;
  final String description;
  final List<String> imagePaths;

  // Supplements only
  final bool isSupplement;
  final List<String> ingredients;
  final String servingSize;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.brand,
    required this.price,
    required this.rating,
    required this.stock,
    required this.description,
    required this.imagePaths,
    required this.isSupplement,
    required this.ingredients,
    required this.servingSize,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final isSup = (json['isSupplement'] as bool?) ?? false;
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      brand: json['brand'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: (json['stock'] as num).toInt(),
      description: json['description'] as String,
      imagePaths: (json['imagePaths'] as List).map((e) => e.toString()).toList(),
      isSupplement: isSup,
      ingredients: isSup
          ? (json['ingredients'] as List? ?? const []).map((e) => e.toString()).toList()
          : const <String>[],
      servingSize: isSup ? (json['servingSize'] as String? ?? '') : '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'brand': brand,
        'price': price,
        'rating': rating,
        'stock': stock,
        'description': description,
        'imagePaths': imagePaths,
        'isSupplement': isSupplement,
        'ingredients': ingredients,
        'servingSize': servingSize,
      };
}
