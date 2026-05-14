import 'package:dio/dio.dart';
import 'package:new_store_app/data/model/product_model.dart';

class ApiService {
  final String baseUrl = 'https://api.escuelajs.co/api/v1/products';

  Future<List<Product>> getProducts() async {
    final dio = Dio();
    final response = await dio.get(baseUrl);
    final List data = response.data;
    return data.map((json) => Product.fromJson(json)).toList();
  }
}
