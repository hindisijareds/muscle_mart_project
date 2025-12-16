import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/validators.dart';
import '../../orders/presentation/orders_controller.dart';
import 'cart_controller.dart';

enum PaymentMethod { cod, card }

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key});

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _address = TextEditingController();
  final _phone = TextEditingController();

  PaymentMethod _method = PaymentMethod.cod;
  bool _placing = false;

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _placing = true);

    try {
      final cartItems = ref.read(cartControllerProvider).value ?? const [];
      if (cartItems.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cart is empty')));
        return;
      }

      await ref.read(ordersControllerProvider.notifier).placeOrder(
            items: cartItems,
            customerName: _name.text.trim(),
            address: _address.text.trim(),
            phone: _phone.text.trim(),
            paymentMethod: _method.name.toUpperCase(),
          );

      await ref.read(cartControllerProvider.notifier).clear();
      if (mounted) context.go('/cart/success');
    } finally {
      if (mounted) setState(() => _placing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final totals = ref.watch(cartTotalsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text('Delivery Details', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _name,
                            decoration: const InputDecoration(labelText: 'Full Name'),
                            validator: Validators.requiredField,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _phone,
                            decoration: const InputDecoration(labelText: 'Phone Number'),
                            validator: Validators.requiredField,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _address,
                            decoration: const InputDecoration(labelText: 'Full Address'),
                            validator: Validators.requiredField,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Payment Method', style: Theme.of(context).textTheme.titleLarge),
                    RadioListTile(
                      value: PaymentMethod.cod,
                      groupValue: _method,
                      onChanged: (v) => setState(() => _method = v!),
                      title: const Text('Cash on Delivery (COD)'),
                    ),
                    RadioListTile(
                      value: PaymentMethod.card,
                      groupValue: _method,
                      onChanged: (v) => setState(() => _method = v!),
                      title: const Text('Card (Mock)'),
                      subtitle: const Text('This is a mock payment for demo purposes.'),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(children: [const Text('Total'), const Spacer(), Text('₱${totals.total.toStringAsFixed(2)}')]),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _placing ? null : _placeOrder,
                        child: _placing
                            ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Text('Place Order'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
