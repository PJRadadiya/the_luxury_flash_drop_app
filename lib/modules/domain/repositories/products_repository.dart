import '../entities/product_price.dart';

abstract class ProductsRepository {
  Stream<ProductPrice> getPriceStream();
  Future<List<ProductPrice>> fetchHistoricalData();
}
