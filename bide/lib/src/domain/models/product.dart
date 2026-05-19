class Product {
  final int? id;
  final int categoryId;
  final String name;
  final String? description;
  final double price;
  final int stock;

  Product({
    this.id,
    required this.categoryId,
    required this.name,
    this.description,
    required this.price,
    this.stock = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      categoryId: map['category_id'] as int,
      name: map['name'] as String,
      description: map['description'] as String?,
      price: (map['price'] as num).toDouble(),
      stock: map['stock'] as int,
    );
  }
}