import '../../../core/storage/hive_storage.dart';
import '../domain/order.dart';

class OrdersRepository {
  Future<List<Order>> load() async {
    final raw = HiveStorage.loadOrders();
    final orders = raw.map(Order.fromJson).toList();
    // Newest first
    orders.sort((a, b) => b.createdAtIso.compareTo(a.createdAtIso));
    return orders;
  }

  Future<void> save(List<Order> orders) async {
    await HiveStorage.saveOrders(orders.map((e) => e.toJson()).toList());
  }
}
