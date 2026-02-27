
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_project/features/products/presentation/bloc/product_event.dart';
import 'package:task_project/features/products/presentation/bloc/product_state.dart';

import '../../domain/usecases/get_products.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts getProducts;

  ProductBloc(this.getProducts) : super(ProductInitial()) {
    on<FetchProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await getProducts();
        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductError("Something went wrong"));
      }
    });
  }
}