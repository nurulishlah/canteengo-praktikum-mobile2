import 'package:canteengo/src/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('navigation badge shows added quantity', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const ProviderScope(child: CanteenGoApp()));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.byTooltip('Tambah Nasi Goreng ke keranjang'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
