import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: SafeArea(
        child: ListView(
          children: [
            ...AppConstants.categories.map(
              (c) => Card(
                child: ListTile(
                  leading: Icon(c == 'Equipment' ? Icons.fitness_center : Icons.local_drink_outlined),
                  title: Text(c),
                  subtitle: const Text('Browse products in this category'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/products?category=$c'),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Card(
              child: ListTile(
                leading: const Icon(Icons.search),
                title: const Text('Browse All'),
                subtitle: const Text('Search, filter, and sort'),
                onTap: () => context.go('/products'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
