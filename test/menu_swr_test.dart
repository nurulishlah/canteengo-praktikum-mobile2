import 'dart:async';

import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';
import 'package:canteengo/src/features/menu/presentation/controllers/menu_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class CacheRepo implements RefreshableMenuRepo {
  final fresh = Completer<List<MenuItem>>();
  @override
  Future<List<MenuItem>> fetchMenu() async => const [
    MenuItem(id: 'a', name: 'Cached', price: 1),
  ];
  @override
  Future<List<MenuItem>> refresh() => fresh.future;
}

void main() {
  test('cached data is shown before refreshed data', () async {
    final repo = CacheRepo();
    final container = ProviderContainer(
      overrides: [menuRepoProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    container.read(menuControllerProvider);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(menuControllerProvider).value!.single.name, 'Cached');
    expect(container.read(menuLastSyncProvider), isNull);
    repo.fresh.complete(const [MenuItem(id: 'a', name: 'Fresh', price: 2)]);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(menuControllerProvider).value!.single.name, 'Fresh');
    expect(container.read(menuLastSyncProvider), isNotNull);
  });
}
