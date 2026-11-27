import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/cart_controller.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartProvider);
    final total = ref.watch(cartTotalProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Anda')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in items)
            ListTile(
              title: Text(item.name),
              subtitle: Text('x${item.qty}'),
              trailing: Text('Rp ${item.price * item.qty}'),
            ),
          ListTile(title: const Text('Total'), trailing: Text('Rp $total')),
          TextButton(
            onPressed: () => ref.read(cartProvider.notifier).clear(),
            child: const Text('Kosongkan Keranjang'),
          ),
        ],
      ),
    );
  }
}
