import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/currency.dart';
import '../../cart/presentation/cart_controller.dart';
import '../../favorites/presentation/favorites_controller.dart';
import 'product_controller.dart';
import 'widgets/product_image.dart';

class ProductDetailsPage extends ConsumerWidget {
  const ProductDetailsPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsync = ref.watch(productByIdProvider(productId));
    final favIds = ref.watch(favoriteIdsProvider);
    final isFav = favIds.contains(productId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
            onPressed: () => ref.read(favoritesControllerProvider.notifier).toggle(productId),
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: SafeArea(
        child: productAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (p) {
            if (p == null) return const Center(child: Text('Product not found.'));
            final img = p.imagePaths.isNotEmpty ? p.imagePaths.first : 'assets/images/placeholder.svg';

            return ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Center(child: ProductImage(path: img, height: 220)),
                  ),
                ),
                const SizedBox(height: 8),
                Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(label: Text(p.category)),
                    Chip(label: Text(p.brand)),
                    Chip(label: Text('⭐ ${p.rating.toStringAsFixed(1)}')),
                    Chip(label: Text(p.stock > 0 ? 'In stock: ${p.stock}' : 'Out of stock')),
                  ],
                ),
                const SizedBox(height: 10),
                Text(Currency.format(p.price), style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Text(p.description),
                const SizedBox(height: 16),

                if (p.isSupplement) ...[
                  Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  if (p.ingredients.isEmpty)
                    const Text('No ingredients listed.')
                  else
                    ...p.ingredients.map((i) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.check_circle_outline),
                          title: Text(i),
                        )),
                  const SizedBox(height: 8),
                  Text('Serving Size', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(p.servingSize.isEmpty ? '-' : p.servingSize),
                  const SizedBox(height: 16),
                ],

                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: p.stock <= 0
                        ? null
                        : () {
                            ref.read(cartControllerProvider.notifier).add(p);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Added to cart')),
                            );
                          },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text('Add to Cart'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
