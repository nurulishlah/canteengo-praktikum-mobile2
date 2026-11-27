import 'package:canteengo/src/features/cart/presentation/controllers/cart_controller.dart';
import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';
import 'package:canteengo/src/features/menu/presentation/screens/menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('unavailable menu item is labeled and cannot be added', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        filteredMenuProvider.overrideWith(
          (ref) => const AsyncValue.data([
            MenuItem(
              id: 'sold',
              name: 'Sold out',
              price: 1000,
              available: false,
            ),
          ]),
        ),
      ],
    );
    addTearDown(container.dispose);
    final semantics = tester.ensureSemantics();

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: MenuScreen()),
      ),
    );
    expect(find.text('Tidak tersedia'), findsOneWidget);
    final button = tester.widget<IconButton>(find.byType(IconButton));
    expect(button.onPressed, isNull);
    expect(
      tester.getSemantics(find.byType(IconButton)),
      matchesSemantics(
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        tooltip: 'Sold out tidak tersedia',
      ),
    );
    expect(container.read(cartProvider), isEmpty);
    semantics.dispose();
  });
}
