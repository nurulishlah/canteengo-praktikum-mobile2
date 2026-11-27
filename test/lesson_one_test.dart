import 'package:canteengo/src/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('menu and initially empty cart are visible', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: CanteenGoApp()));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Nasi Goreng'), findsOneWidget);
    await tester.tap(find.text('Ke Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Rp 0'), findsOneWidget);
  });
}
