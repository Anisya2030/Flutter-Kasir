class TransactionItemModel {
  final String menuId;
  final String menuName;
  final int quantity;
  final double price;

  TransactionItemModel({
    required this.menuId,
    required this.menuName,
    required this.quantity,
    required this.price,
  });

  double get subtotal => price * quantity;

  factory TransactionItemModel.fromJson(Map<String, dynamic> json) {
    return TransactionItemModel(
      menuId: json['menu_id'] as String,
      menuName: json['menu_name'] as String,
      quantity: json['quantity'] as int,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'menu_id': menuId,
      'menu_name': menuName,
      'quantity': quantity,
      'price': price,
    };
  }

  TransactionItemModel copyWith({
    String? menuId,
    String? menuName,
    int? quantity,
    double? price,
  }) {
    return TransactionItemModel(
      menuId: menuId ?? this.menuId,
      menuName: menuName ?? this.menuName,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
    );
  }
}
