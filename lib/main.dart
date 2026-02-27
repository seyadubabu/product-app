import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/network/dio_client.dart';
import 'features/products/data/datasource/product_remote_datasource.dart';
import 'features/products/data/repository/product_repository_impl.dart';
import 'features/products/domain/usecases/get_products.dart';
import 'features/products/presentation/bloc/product_bloc.dart';
import 'features/products/presentation/bloc/product_event.dart';
import 'features/products/presentation/pages/product_page.dart';

void main() {
  final dio = DioClient().dio;
  final remoteDataSource = ProductRemoteDataSourceImpl(dio);
  final repository = ProductRepositoryImpl(remoteDataSource);
  final getProducts = GetProducts(repository);

  runApp(MyApp(getProducts));
}

class MyApp extends StatelessWidget {
  final GetProducts getProducts;

  const MyApp(this.getProducts, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => ProductBloc(getProducts)..add(FetchProducts()),
        child: const ProductPage(),
      ),
    );
  }
}
