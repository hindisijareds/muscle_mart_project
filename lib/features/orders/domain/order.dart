class Order {
  final String id;
  final String createdAtIso;
  final String customerName;
  final String address;
  final String phone;
  final String paymentMethod;
  final double subtotal;
  final double shipping;
  final double total;

  // Store only minimal item info for history (no heavy objects needed).
  final List<Map<String, dynamic>> items;

  const Order({
    required this.id,
    required this.createdAtIso,
    required this.customerName,
    required this.address,
    required this.phone,
    required this.paymentMethod,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.items,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'createdAtIso': createdAtIso,
        'customerName': customerName,
        'address': address,
        'phone': phone,
        'paymentMethod': paymentMethod,
        'subtotal': subtotal,
        'shipping': shipping,
        'total': total,
        'items': items,
      };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        createdAtIso: json['createdAtIso'] as String,
        customerName: json['customerName'] as String,
        address: json['address'] as String,
        phone: json['phone'] as String,
        paymentMethod: json['paymentMethod'] as String,
        subtotal: (json['subtotal'] as num).toDouble(),
        shipping: (json['shipping'] as num).toDouble(),
        total: (json['total'] as num).toDouble(),
        items: (json['items'] as List).map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
}
