import '../../products/domain/product.dart';

class CartItem {
  final Product product;
  final int qty;

  const CartItem({required this.product, required this.qty});

  CartItem copyWith({Product? product, int? qty}) => CartItem(
        product: product ?? this.product,
        qty: qty ?? this.qty,
      );

  Map<String, dynamic> toJson() => {
        'product': product.toJson(),
        'qty': qty,
      };

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        product: Product.fromJson(Map<String, dynamic>.from(json['product'] as Map)),
        qty: (json['qty'] as num).toInt(),
      );
}

class CartTotals {
  final double subtotal;
  final double shipping;
  final double total;

  const CartTotals({required this.subtotal, required this.shipping, required this.total});
}
