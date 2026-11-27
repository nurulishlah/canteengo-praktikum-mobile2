import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/cart/presentation/controllers/cart_controller.dart';

import 'package:go_router/go_router.dart';

class ResponsiveScaffold extends ConsumerWidget {
  const ResponsiveScaffold({
    super.key,
    required this.child,
    required this.currentIndex,
  });
  final Widget child;
  final int currentIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(
      cartProvider.select(
        (items) => items.fold<int>(0, (sum, item) => sum + item.qty),
      ),
    );
    Widget cartIcon() => Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: const Icon(Icons.shopping_cart),
    );
    void navigate(int index) =>
        context.goNamed(['menu', 'orders', 'cart'][index]);
    if (MediaQuery.sizeOf(context).width < 600) {
      return Scaffold(
        body: child,
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: navigate,
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.restaurant_menu),
              label: 'Menu',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long),
              label: 'Pesanan',
            ),
            NavigationDestination(icon: cartIcon(), label: 'Keranjang'),
          ],
        ),
      );
    }
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: currentIndex,
            onDestinationSelected: navigate,
            labelType: NavigationRailLabelType.all,
            destinations: [
              NavigationRailDestination(
                icon: Icon(Icons.restaurant_menu),
                label: Text('Menu'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.receipt_long),
                label: Text('Pesanan'),
              ),
              NavigationRailDestination(
                icon: cartIcon(),
                label: Text('Keranjang'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
