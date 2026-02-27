import '../entities/products.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
}