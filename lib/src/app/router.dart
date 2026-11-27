import 'package:go_router/go_router.dart';

import 'layout/responsive_scaffold.dart';
import '../features/menu/presentation/screens/menu_screen.dart';
import '../features/orders/presentation/screens/orders_screen.dart';
import '../features/cart/presentation/screens/cart_screen.dart';

final router = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) => ResponsiveScaffold(
        currentIndex: switch (state.uri.path) {
          '/orders' => 1,
          '/cart' => 2,
          _ => 0,
        },
        child: child,
      ),
      routes: [
        GoRoute(
          path: '/',
          name: 'menu',
          builder: (context, state) => const MenuScreen(),
        ),
        GoRoute(
          path: '/orders',
          name: 'orders',
          builder: (context, state) => const OrdersScreen(),
        ),
        GoRoute(
          path: '/cart',
          name: 'cart',
          builder: (context, state) => const CartScreen(),
        ),
      ],
    ),
  ],
);
