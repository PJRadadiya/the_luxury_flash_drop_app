import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../domain/entities/product_price.dart';
import '../../domain/repositories/products_repository.dart';

class ProductRepository implements ProductsRepository {
  final Random _random = Random();

  @override
  Stream<ProductPrice> getPriceStream() async* {
    double currentPrice = 50000.0;
    int inventory = 100;

    while (true) {
      await Future.delayed(const Duration(milliseconds: 800));
      currentPrice += (_random.nextDouble() - 0.5) * 200;
      inventory = max(0, inventory - (_random.nextInt(2)));
      
      yield ProductPrice(
        price: currentPrice,
        inventory: inventory,
        timestamp: DateTime.now(),
      );
    }
  }

  @override
  Future<List<ProductPrice>> fetchHistoricalData() async {
    // Simulate fetching a massive JSON payload
    final String jsonString = await compute(_generateMassiveJson, 50000);
    
    // Parse the data using an Isolate
    return await compute(_parseHistoricalData, jsonString);
  }
}

String _generateMassiveJson(int count) {
  final List<Map<String, dynamic>> data = List.generate(count, (index) {
    return {
      'price': 45000.0 + (index * 0.1) + (Random().nextDouble() * 100),
      'inventory': 1000,
      'timestamp': DateTime.now().subtract(Duration(minutes: count - index)).toIso8601String(),
    };
  });
  return jsonEncode(data);
}

List<ProductPrice> _parseHistoricalData(String jsonString) {
  final List<dynamic> decoded = jsonDecode(jsonString);
  return decoded.map((item) => ProductPrice.fromJson(item as Map<String, dynamic>)).toList();
}
