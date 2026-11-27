import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/error_state.dart';
import '../controllers/orders_controller.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersStreamProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Pesanan')),
      body: orders.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            const ErrorState(title: 'Gagal memuat pesanan'),
        data: (items) => ListView(
          children: [for (final item in items) ListTile(title: Text(item))],
        ),
      ),
    );
  }
}
