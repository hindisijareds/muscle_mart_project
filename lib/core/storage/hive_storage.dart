import 'package:hive/hive.dart';

import '../constants/storage_keys.dart';

class HiveStorage {
  HiveStorage._();

  static const String boxCart = 'mm_cart';
  static const String boxFavorites = 'mm_favorites';
  static const String boxOrders = 'mm_orders';

  static Box get _cart => Hive.box(boxCart);
  static Box get _favorites => Hive.box(boxFavorites);
  static Box get _orders => Hive.box(boxOrders);

  // CART
  static List<Map<String, dynamic>> loadCartItems() {
    final raw = _cart.get(StorageKeys.cartItems);
    if (raw is List) {
      return raw.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
    }
    return <Map<String, dynamic>>[];
    }

  static Future<void> saveCartItems(List<Map<String, dynamic>> items) async {
    await _cart.put(StorageKeys.cartItems, items);
  }

  // FAVORITES
  static List<String> loadFavoriteIds() {
    final raw = _favorites.get(StorageKeys.favoriteIds);
    if (raw is List) {
      return raw.whereType<String>().toList();
    }
    return <String>[];
  }

  static Future<void> saveFavoriteIds(List<String> ids) async {
    await _favorites.put(StorageKeys.favoriteIds, ids);
  }

  // ORDERS
  static List<Map<String, dynamic>> loadOrders() {
    final raw = _orders.get(StorageKeys.orders);
    if (raw is List) {
      return raw.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
    }
    return <Map<String, dynamic>>[];
  }

  static Future<void> saveOrders(List<Map<String, dynamic>> orders) async {
    await _orders.put(StorageKeys.orders, orders);
  }
}
