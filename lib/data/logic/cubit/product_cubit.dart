import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:new_store_app/data/model/product_model.dart';
import 'package:new_store_app/service/api_service.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit({required this.apiService}) : super(ProductInitial());
  final ApiService apiService;
  Future<void> getProducts() async {
    emit(ProductLoading());
    try {
      final products = await apiService.getProducts();
      emit(ProductSuccess(products: products));
    } catch (e) {
      emit(ProductFailure(message: e.toString()));
    }
  }
}
