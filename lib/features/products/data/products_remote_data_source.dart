import 'package:dio/dio.dart';

import '../../../core/errors/app_exceptions.dart';
import '../domain/product.dart';

class ProductsRemoteDataSource {
  ProductsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<Product>> fetchProducts() async {
    try {
      final res = await _dio.get('/products');
      if (res.statusCode == 200 && res.data is List) {
        final list = (res.data as List).cast<dynamic>();
        return list.map((e) => Product.fromJson(Map<String, dynamic>.from(e as Map))).toList();
      }
      throw AppException('Invalid products response');
    } catch (e) {
      throw AppException('Failed to load products');
    }
  }
}
