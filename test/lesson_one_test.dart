import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';
import 'package:canteengo/src/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('menu and initially empty cart are visible', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuRepoProvider.overrideWithValue(FakeMenuRepo())],
        child: const CanteenGoApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Nasi Goreng'), findsOneWidget);
    await tester.tap(find.text('Ke Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Rp 0'), findsOneWidget);
  });
}
