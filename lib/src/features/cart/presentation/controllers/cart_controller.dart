import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/cart_item.dart';
import '../../../menu/presentation/controllers/menu_controller.dart';
import '../../../menu/domain/models/menu_item.dart';

class CartController extends StateNotifier<List<CartItem>> {
  CartController(this.readMenu) : super(const []);

  final AsyncValue<List<MenuItem>> Function() readMenu;

  void add(CartItem item) {
    final menu = readMenu();
    if (menu is! AsyncData<List<MenuItem>> ||
        !menu.value.any(
          (entry) => entry.id == item.menuId && entry.available,
        )) {
      return;
    }
    // Optimistic: langsung update UI
    final i = state.indexWhere((e) => e.menuId == item.menuId);
    if (i == -1) {
      state = [...state, item];
    } else {
      final curr = state[i];
      state = [
        for (var j = 0; j < state.length; j++)
          if (j == i) curr.copyWith(qty: curr.qty + item.qty) else state[j],
      ];
    }
  }

  void remove(String menuId) {
    state = state.where((e) => e.menuId != menuId).toList();
  }

  void setQty(String menuId, int qty) {
    state = [
      for (final e in state)
        if (e.menuId == menuId) e.copyWith(qty: qty) else e,
    ];
  }

  void clear() => state = [];

  int get total => state.fold(0, (sum, e) => sum + e.price * e.qty);
}

final cartProvider = StateNotifierProvider<CartController, List<CartItem>>(
  (ref) => CartController(() => ref.read(menuControllerProvider)),
);

final cartTotalProvider = Provider<int>(
  (ref) => ref
      .watch(cartProvider)
      .fold(0, (sum, item) => sum + item.price * item.qty),
);
