import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

/// Dio client that serves mock responses from local assets.
/// This satisfies "Networking: Dio" while keeping data local/offline.
class MockDio {
  MockDio._();

  static Dio create() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Only one endpoint for now: GET /products
          final path = options.path;

          if (options.method.toUpperCase() == 'GET' && path.endsWith('/products')) {
            // Simulate network delay
            await Future<void>.delayed(const Duration(milliseconds: 500));

            final jsonStr = await rootBundle.loadString('assets/data/products.json');
            final data = json.decode(jsonStr);

            return handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: data,
              ),
            );
          }

          // Any other endpoint returns 404
          return handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 404,
              data: {'message': 'Not Found (mock)'},
            ),
          );
        },
      ),
    );

    return dio;
  }
}
