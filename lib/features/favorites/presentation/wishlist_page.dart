import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../products/presentation/product_controller.dart';
import '../../products/presentation/widgets/product_card.dart';
import 'favorites_controller.dart';

class WishlistPage extends ConsumerWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favIds = ref.watch(favoriteIdsProvider);
    final productsAsync = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: SafeArea(
        child: productsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (products) {
            final list = products.where((p) => favIds.contains(p.id)).toList();
            if (list.isEmpty) {
              return const Center(child: Text('No favorites yet. Tap ❤️ on a product.'));
            }
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) => ProductCard(product: list[i]),
            );
          },
        ),
      ),
    );
  }
}
