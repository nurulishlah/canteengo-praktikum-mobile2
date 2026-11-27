import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('menu controller transitions from loading to repository data', () async {
    final container = ProviderContainer(
      overrides: [menuRepoProvider.overrideWithValue(FakeMenuRepo())],
    );
    addTearDown(container.dispose);
    expect(container.read(menuControllerProvider).isLoading, isTrue);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    expect(container.read(menuControllerProvider).value!.length, 3);
    expect(container.read(menuRepoProvider), isA<FakeMenuRepo>());
  });
}
