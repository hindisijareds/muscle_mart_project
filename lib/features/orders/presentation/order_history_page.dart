import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/currency.dart';
import 'orders_controller.dart';

class OrderHistoryPage extends ConsumerWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: SafeArea(
        child: ordersAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (orders) {
            if (orders.isEmpty) {
              return const Center(child: Text('No orders yet.'));
            }
            return ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, i) {
                final o = orders[i];
                final created = DateTime.tryParse(o.createdAtIso);
                return Card(
                  child: ListTile(
                    title: Text(o.id),
                    subtitle: Text(
                      '${created != null ? created.toLocal().toString().substring(0, 16) : o.createdAtIso}\n'
                      '${o.paymentMethod} • ${o.items.length} item(s)',
                    ),
                    isThreeLine: true,
                    trailing: Text(Currency.format(o.total)),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
