import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/product_repository.dart';
import '../domain/product.dart';
import '../domain/product_query.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) => ProductRepository());

final productsProvider = FutureProvider<List<Product>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return repo.getProducts();
});

final productByIdProvider = FutureProvider.family<Product?, String>((ref, id) async {
  final repo = ref.watch(productRepositoryProvider);
  return repo.getById(id);
});

final productQueryProvider = StateProvider<ProductQuery>((ref) => const ProductQuery());

final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final query = ref.watch(productQueryProvider);
  final productsAsync = ref.watch(productsProvider);

  return productsAsync.whenData((products) {
    Iterable<Product> out = products;

    if (query.category != null && query.category!.isNotEmpty) {
      out = out.where((p) => p.category == query.category);
    }
    if (query.brand != null && query.brand!.isNotEmpty) {
      out = out.where((p) => p.brand == query.brand);
    }
    if (query.minPrice != null) {
      out = out.where((p) => p.price >= query.minPrice!);
    }
    if (query.maxPrice != null) {
      out = out.where((p) => p.price <= query.maxPrice!);
    }
    if (query.searchText.trim().isNotEmpty) {
      final s = query.searchText.trim().toLowerCase();
      out = out.where((p) =>
          p.name.toLowerCase().contains(s) ||
          p.brand.toLowerCase().contains(s) ||
          p.category.toLowerCase().contains(s));
    }

    final list = out.toList();

    switch (query.sort) {
      case SortOption.priceLowHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighLow:
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.newest:
        // Our mock JSON has no createdAt; treat later items as "newer".
        // Keep original order from JSON by doing nothing.
        break;
    }

    return list;
  });
});
