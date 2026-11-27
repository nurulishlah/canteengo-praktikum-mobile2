import 'package:canteengo/src/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('exercise menu and dummy cart count are visible', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: CanteenGoApp()));
    expect(find.text('Ayam Geprek'), findsOneWidget);
    await tester.tap(find.text('Ke Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Total 2 item di keranjang'), findsOneWidget);
  });
}
