import 'package:canteengo/src/features/orders/data/repo/orders_repo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('orders emit pending then preparing', () async {
    final events = await OrdersRepo().watchOrders().toList();
    expect(events, [
      ['#1001 (Pending)'],
      ['#1001 (Preparing)'],
    ]);
  });
}
