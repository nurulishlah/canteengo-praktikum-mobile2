import 'package:canteengo/src/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('menu displays items and navigates to cart', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: CanteenGoApp()));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('CanteenGo — Menu'), findsOneWidget);
    expect(find.text('Nasi Goreng'), findsOneWidget);
    await tester.tap(find.text('Ke Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Keranjang Anda'), findsOneWidget);
  });
}
