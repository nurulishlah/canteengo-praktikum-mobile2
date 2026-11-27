import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';
import 'package:canteengo/src/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('menu displays items and navigates to cart', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuRepoProvider.overrideWithValue(FakeMenuRepo())],
        child: const CanteenGoApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('CanteenGo — Menu'), findsOneWidget);
    expect(find.text('Belum ada sinkronisasi pada sesi ini'), findsOneWidget);
    expect(find.text('Nasi Goreng'), findsOneWidget);
    await tester.tap(find.text('Ke Keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('Keranjang Anda'), findsOneWidget);
  });
}
