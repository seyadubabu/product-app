import 'package:dio/dio.dart';

import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ProductModel>> fetchProducts() async {
    final response = await dio.get('/products');

    List<ProductModel> products = (response.data as List)
        .map((json) => ProductModel.fromJson(json))
        .toList();
    print("-->${products[0].toJson().toString()}");
    return products;
  }
}