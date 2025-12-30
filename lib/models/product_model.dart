class ProductModel {
  final String id;
  final String userId;
  final String name;
  final double price;
  final String? imageUrl;
  final String? category;
  final int stock;
  final String? barcode;
  final DateTime createdAt;

  ProductModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.price,
    this.imageUrl,
    this.category,
    this.stock = 0,
    this.barcode,
    required this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image_url'] as String?,
      category: json['category'] as String?,
      stock: json['stock'] as int? ?? 0,
      barcode: json['barcode'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'price': price,
      'image_url': imageUrl,
      'category': category,
      'stock': stock,
      'barcode': barcode,
      'created_at': createdAt.toIso8601String(),
    };
  }

  ProductModel copyWith({
    String? id,
    String? userId,
    String? name,
    double? price,
    String? imageUrl,
    String? category,
    int? stock,
    String? barcode,
    DateTime? createdAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      barcode: barcode ?? this.barcode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
