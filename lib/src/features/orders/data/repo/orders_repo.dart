import 'dart:async';

class OrdersRepo {
  // simulasi status pesanan realtime
  Stream<List<String>> watchOrders() async* {
    yield const ['#1001 (Pending)'];
    await Future.delayed(const Duration(seconds: 2));
    yield const ['#1001 (Preparing)'];
  }
}
