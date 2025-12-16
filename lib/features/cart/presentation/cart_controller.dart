import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../products/domain/product.dart';
import '../data/cart_repository.dart';
import '../domain/cart_models.dart';

final cartRepositoryProvider = Provider<CartRepository>((ref) => CartRepository());

final cartControllerProvider = StateNotifierProvider<CartController, AsyncValue<List<CartItem>>>((ref) {
  final repo = ref.watch(cartRepositoryProvider);
  return CartController(repo)..load();
});

final cartTotalsProvider = Provider<CartTotals>((ref) {
  final repo = ref.watch(cartRepositoryProvider);
  final itemsAsync = ref.watch(cartControllerProvider);
  final items = itemsAsync.value ?? const <CartItem>[];
  return repo.totals(items);
});

class CartController extends StateNotifier<AsyncValue<List<CartItem>>> {
  CartController(this._repo) : super(const AsyncValue.loading());

  final CartRepository _repo;

  Future<void> load() async {
    try {
      final items = await _repo.load();
      state = AsyncValue.data(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> _persist(List<CartItem> items) async {
    state = AsyncValue.data(items);
    await _repo.save(items);
  }

  Future<void> add(Product p) async {
    final items = [...(state.value ?? const <CartItem>[])];
    final idx = items.indexWhere((i) => i.product.id == p.id);
    if (idx >= 0) {
      final updated = items[idx].copyWith(qty: items[idx].qty + 1);
      items[idx] = updated;
    } else {
      items.add(CartItem(product: p, qty: 1));
    }
    await _persist(items);
  }

  Future<void> remove(String productId) async {
    final items = [...(state.value ?? const <CartItem>[])];
    items.removeWhere((i) => i.product.id == productId);
    await _persist(items);
  }

  Future<void> setQty(String productId, int qty) async {
    final items = [...(state.value ?? const <CartItem>[])];
    final idx = items.indexWhere((i) => i.product.id == productId);
    if (idx < 0) return;

    if (qty <= 0) {
      items.removeAt(idx);
    } else {
      items[idx] = items[idx].copyWith(qty: qty);
    }
    await _persist(items);
  }

  Future<void> clear() async {
    await _repo.clear();
    state = const AsyncValue.data(<CartItem>[]);
  }
}
