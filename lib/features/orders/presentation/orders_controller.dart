import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../cart/domain/cart_models.dart';
import '../data/orders_repository.dart';
import '../domain/order.dart';

final ordersRepositoryProvider = Provider<OrdersRepository>((ref) => OrdersRepository());

final ordersControllerProvider = StateNotifierProvider<OrdersController, AsyncValue<List<Order>>>((ref) {
  final repo = ref.watch(ordersRepositoryProvider);
  return OrdersController(repo)..load();
});

class OrdersController extends StateNotifier<AsyncValue<List<Order>>> {
  OrdersController(this._repo) : super(const AsyncValue.loading());

  final OrdersRepository _repo;

  Future<void> load() async {
    try {
      final orders = await _repo.load();
      state = AsyncValue.data(orders);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> placeOrder({
    required List<CartItem> items,
    required String customerName,
    required String address,
    required String phone,
    required String paymentMethod,
  }) async {
    final subtotal = items.fold<double>(0, (sum, i) => sum + (i.product.price * i.qty));
    final shipping = items.isEmpty ? 0.0 : AppConstants.shippingFee;
    final total = subtotal + shipping;

    final now = DateTime.now();
    final order = Order(
      id: 'ORD-${now.millisecondsSinceEpoch}',
      createdAtIso: now.toIso8601String(),
      customerName: customerName,
      address: address,
      phone: phone,
      paymentMethod: paymentMethod,
      subtotal: subtotal,
      shipping: shipping,
      total: total,
      items: items
          .map((i) => {
                'productId': i.product.id,
                'name': i.product.name,
                'qty': i.qty,
                'price': i.product.price,
              })
          .toList(),
    );

    final list = [...(state.value ?? const <Order>[])];
    list.insert(0, order);

    state = AsyncValue.data(list);
    await _repo.save(list);
  }
}
