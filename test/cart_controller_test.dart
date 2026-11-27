import 'package:canteengo/src/features/cart/domain/models/cart_item.dart';
import 'package:canteengo/src/features/cart/presentation/controllers/cart_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';

class AvailabilityRepo implements MenuRepo {
  @override
  Future<List<MenuItem>> fetchMenu() async => const [
    MenuItem(id: 'sold', name: 'Sold out', price: 1000, available: false),
  ];
}

void main() {
  test(
    'provider rejects unavailable menu items even when called directly',
    () async {
      final container = ProviderContainer(
        overrides: [menuRepoProvider.overrideWithValue(AvailabilityRepo())],
      );
      addTearDown(container.dispose);
      await container.read(menuControllerProvider.notifier).load();
      container
          .read(cartProvider.notifier)
          .add(const CartItem(menuId: 'sold', name: 'Sold out', price: 1000));
      expect(container.read(cartProvider), isEmpty);
    },
  );
  test(
    'adding twice updates quantity and total; clearing resets both',
    () async {
      final container = ProviderContainer(
        overrides: [menuRepoProvider.overrideWithValue(FakeMenuRepo())],
      );
      addTearDown(container.dispose);
      await container.read(menuControllerProvider.notifier).load();
      final controller = container.read(cartProvider.notifier);
      const item = CartItem(menuId: 'm1', name: 'Nasi Goreng', price: 20000);
      controller.add(item);
      controller.add(item);
      expect(container.read(cartProvider).single.qty, 2);
      expect(container.read(cartTotalProvider), 40000);
      controller.clear();
      expect(container.read(cartTotalProvider), 0);
    },
  );
}
