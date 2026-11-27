import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';
import 'package:canteengo/src/features/menu/presentation/screens/menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('category selection filters menu', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuRepoProvider.overrideWithValue(FakeMenuRepo())],
        child: const MaterialApp(home: MenuScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Minuman'));
    await tester.pump();
    expect(find.text('Es Teh Manis'), findsOneWidget);
    expect(find.text('Nasi Goreng'), findsNothing);
  });
}
