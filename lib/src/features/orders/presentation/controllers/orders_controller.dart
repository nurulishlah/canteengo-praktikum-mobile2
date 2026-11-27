import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repo/orders_repo.dart';

final ordersRepoProvider = Provider((ref) => OrdersRepo());

final ordersStreamProvider = StreamProvider<List<String>>((ref) {
  return ref.watch(ordersRepoProvider).watchOrders();
});
