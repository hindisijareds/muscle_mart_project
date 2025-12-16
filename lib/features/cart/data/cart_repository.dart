import '../../../core/constants/app_constants.dart';
import '../../../core/storage/hive_storage.dart';
import '../domain/cart_models.dart';

class CartRepository {
  Future<List<CartItem>> load() async {
    final raw = HiveStorage.loadCartItems();
    return raw.map(CartItem.fromJson).toList();
  }

  Future<void> save(List<CartItem> items) async {
    final raw = items.map((e) => e.toJson()).toList();
    await HiveStorage.saveCartItems(raw);
  }

  CartTotals totals(List<CartItem> items) {
    final subtotal = items.fold<double>(0, (sum, i) => sum + (i.product.price * i.qty));
    final shipping = items.isEmpty ? 0.0 : AppConstants.shippingFee;
    final total = subtotal + shipping;
    return CartTotals(subtotal: subtotal, shipping: shipping, total: total);
  }

  Future<void> clear() async => HiveStorage.saveCartItems([]);
}
