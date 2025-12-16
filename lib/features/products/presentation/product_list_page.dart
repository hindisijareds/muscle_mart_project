import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../domain/product_query.dart';
import 'product_controller.dart';
import 'widgets/product_card.dart';

class ProductListPage extends ConsumerStatefulWidget {
  const ProductListPage({super.key, this.initialCategory});

  final String? initialCategory;

  @override
  ConsumerState<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends ConsumerState<ProductListPage> {
  final _search = TextEditingController();

  double? _min;
  double? _max;

  @override
  void initState() {
    super.initState();
    if (widget.initialCategory != null && widget.initialCategory!.isNotEmpty) {
      Future<void>.microtask(() {
        ref.read(productQueryProvider.notifier).state =
            ref.read(productQueryProvider).copyWith(category: widget.initialCategory);
      });
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _applyQuery({String? category, String? brand, SortOption? sort}) {
    final current = ref.read(productQueryProvider);
    ref.read(productQueryProvider.notifier).state = current.copyWith(
      category: category,
      brand: brand,
      minPrice: _min,
      maxPrice: _max,
      searchText: _search.text,
      sort: sort,
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(productQueryProvider);
    final listAsync = ref.watch(filteredProductsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Column(
                children: [
                  TextField(
                    controller: _search,
                    decoration: InputDecoration(
                      hintText: 'Search products, brands...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _search.clear();
                          _applyQuery();
                        },
                      ),
                    ),
                    onChanged: (_) => _applyQuery(),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: query.category,
                          decoration: const InputDecoration(labelText: 'Category'),
                          items: [
                            const DropdownMenuItem(value: null, child: Text('All')),
                            ...AppConstants.categories.map((c) => DropdownMenuItem(value: c, child: Text(c))),
                          ],
                          onChanged: (v) => _applyQuery(category: v),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: query.brand,
                          decoration: const InputDecoration(labelText: 'Brand'),
                          items: [
                            const DropdownMenuItem(value: null, child: Text('All')),
                            ...AppConstants.brands.map((b) => DropdownMenuItem(value: b, child: Text(b))),
                          ],
                          onChanged: (v) => _applyQuery(brand: v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(labelText: 'Min ₱'),
                          keyboardType: TextInputType.number,
                          onChanged: (v) {
                            _min = double.tryParse(v);
                            _applyQuery();
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(labelText: 'Max ₱'),
                          keyboardType: TextInputType.number,
                          onChanged: (v) {
                            _max = double.tryParse(v);
                            _applyQuery();
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      DropdownButton<SortOption>(
                        value: query.sort,
                        onChanged: (v) => _applyQuery(sort: v),
                        items: const [
                          DropdownMenuItem(value: SortOption.newest, child: Text('Newest')),
                          DropdownMenuItem(value: SortOption.priceLowHigh, child: Text('Price ↑')),
                          DropdownMenuItem(value: SortOption.priceHighLow, child: Text('Price ↓')),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: listAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error loading products: $e')),
                data: (list) {
                  if (list.isEmpty) {
                    return const Center(child: Text('No products found. Try adjusting filters.'));
                  }
                  return ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, i) => ProductCard(product: list[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
