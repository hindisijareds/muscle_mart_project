import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../products/presentation/product_controller.dart';
import '../../products/presentation/widgets/product_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Muscle Mart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () => context.go('/products'),
          ),
        ],
      ),
      body: SafeArea(
        child: productsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (products) {
            final featured = products.take(6).toList();

            return ListView(
              children: [
                const SizedBox(height: 8),

                // HERO
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Container(
                    height: 170,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: theme.colorScheme.outline),
                      color: theme.colorScheme.surface,
                      image: const DecorationImage(
                        image: AssetImage('assets/images/banners/home_hero_01.jpg'),
                        fit: BoxFit.cover,
                        opacity: 0.55,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Train smarter.', style: theme.textTheme.headlineSmall),
                          const SizedBox(height: 6),
                          Text(
                            'Premium gear & supplements\nin a clean shopping experience.',
                            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white.withOpacity(0.85)),
                          ),
                          const Spacer(),
                          SizedBox(
                            width: 170,
                            child: FilledButton(
                              onPressed: () => context.go('/products'),
                              child: const Text('Shop Now'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // CATEGORIES
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: _CategoryCard(
                          title: 'Equipment',
                          subtitle: 'Dumbbells • Bench • Cardio',
                          image: 'assets/images/categories/equipment.png',
                          onTap: () => context.go('/products?category=Equipment'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _CategoryCard(
                          title: 'Supplements',
                          subtitle: 'Protein • Creatine • Vitamins',
                          image: 'assets/images/categories/supplements.png',
                          onTap: () => context.go('/products?category=Supplements'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Featured title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      Text('Featured', style: theme.textTheme.titleLarge),
                      const Spacer(),
                      TextButton(
                        onPressed: () => context.go('/products'),
                        child: const Text('View all'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),
                ...featured.map((p) => ProductCard(product: p)),

                const SizedBox(height: 18),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: theme.colorScheme.outline),
        ),
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.25),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.colorScheme.outline.withOpacity(0.7)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.image_outlined),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
