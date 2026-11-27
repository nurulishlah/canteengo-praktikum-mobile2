import 'package:canteengo/src/features/orders/domain/models/order_item.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('order item preserves nullable note through JSON', () {
    const item = OrderItem(id: '1', menuItemId: 'm1', quantity: 2);
    expect(OrderItem.fromJson(item.toJson()), item);
    expect(item.note, isNull);
  });
}
