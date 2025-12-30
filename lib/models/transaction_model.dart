import 'transaction_item_model.dart';

class TransactionModel {
  final String id;
  final String userId;
  final List<TransactionItemModel> items;
  final double totalPrice;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.createdAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    final itemsList = json['items'] as List<dynamic>;
    return TransactionModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      items: itemsList
          .map(
            (item) =>
                TransactionItemModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      totalPrice: (json['total_price'] as num).toDouble(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'total_price': totalPrice,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
