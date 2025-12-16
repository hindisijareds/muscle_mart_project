import 'package:dio/dio.dart';

import '../../../core/network/mock_dio.dart';
import '../domain/product.dart';
import 'products_remote_data_source.dart';

class ProductRepository {
  ProductRepository({Dio? dio}) : _dio = dio ?? MockDio.create() {
    _remote = ProductsRemoteDataSource(_dio);
  }

  final Dio _dio;
  late final ProductsRemoteDataSource _remote;

  List<Product>? _cache;

  Future<List<Product>> getProducts({bool forceRefresh = false}) async {
    if (!forceRefresh && _cache != null) return _cache!;
    _cache = await _remote.fetchProducts();
    return _cache!;
  }

  Future<Product?> getById(String id) async {
    final list = await getProducts();
    try {
      return list.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
