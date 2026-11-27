import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';
import 'package:canteengo/src/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('menu grid uses two columns on phone and three on tablet', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(500, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuRepoProvider.overrideWithValue(FakeMenuRepo())],
        child: const CanteenGoApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    SliverGridDelegateWithFixedCrossAxisCount delegate() =>
        tester.widget<GridView>(find.byType(GridView)).gridDelegate
            as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate().crossAxisCount, 2);
    tester.view.physicalSize = const Size(800, 800);
    await tester.pumpAndSettle();
    expect(delegate().crossAxisCount, 3);
  });
}
