import 'package:canteengo/src/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('adding a menu item shows it and total in cart', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: CanteenGoApp()));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.byTooltip('Tambah Nasi Goreng ke keranjang'));
    await tester.pump();
    await tester.tap(find.text('Ke Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Nasi Goreng'), findsOneWidget);
    expect(find.text('Rp 20000'), findsWidgets);
  });
}
