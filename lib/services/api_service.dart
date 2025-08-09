import 'package:dio/dio.dart';
import 'package:untitled1/models/product_model.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static Future<List<Product>> fetchProducts() async {
    try {
      final response = await _dio.get(
        '/products',
        queryParameters: {
          'select': 'id,title,description,category,price,thumbnail',
        },
      );

      List<dynamic> productsJson = response.data['products'];
      return productsJson.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      throw Exception("API Error: $e");
    }
  }
}


