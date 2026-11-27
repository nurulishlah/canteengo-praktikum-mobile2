import 'package:canteengo/src/features/cart/domain/models/cart_item.dart';
import 'package:canteengo/src/features/cart/presentation/controllers/cart_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('adding twice updates quantity and total; clearing resets both', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = container.read(cartProvider.notifier);
    const item = CartItem(menuId: 'm1', name: 'Nasi Goreng', price: 20000);
    controller.add(item);
    controller.add(item);
    expect(container.read(cartProvider).single.qty, 2);
    expect(container.read(cartTotalProvider), 40000);
    controller.clear();
    expect(container.read(cartTotalProvider), 0);
  });
}
