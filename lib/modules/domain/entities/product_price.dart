import 'package:equatable/equatable.dart';

class ProductPrice extends Equatable {
  final double price;
  final int inventory;
  final DateTime timestamp;

  const ProductPrice({
    required this.price,
    required this.inventory,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [price, inventory, timestamp];

  factory ProductPrice.fromJson(Map<String, dynamic> json) {
    return ProductPrice(
      price: (json['price'] as num).toDouble(),
      inventory: json['inventory'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
