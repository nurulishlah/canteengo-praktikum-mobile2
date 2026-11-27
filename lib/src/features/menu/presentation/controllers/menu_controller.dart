import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repo/menu_repo.dart';
import '../../domain/models/menu_item.dart';

final menuRepoProvider = Provider<MenuRepo>((ref) => FakeMenuRepo());

class MenuController extends StateNotifier<AsyncValue<List<MenuItem>>> {
  MenuController(this.repo) : super(const AsyncValue.loading()) {
    load();
  }
  final MenuRepo repo;
  Future<void> load() async {
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(repo.fetchMenu);
    if (mounted) state = result;
  }
}

final menuControllerProvider =
    StateNotifierProvider<MenuController, AsyncValue<List<MenuItem>>>(
      (ref) => MenuController(ref.watch(menuRepoProvider)),
    );

final menuCategoryProvider = StateProvider<String?>((ref) => null);
final filteredMenuProvider = Provider<AsyncValue<List<MenuItem>>>((ref) {
  final category = ref.watch(menuCategoryProvider);
  return ref
      .watch(menuControllerProvider)
      .whenData(
        (items) => category == null
            ? items
            : items.where((item) => item.category == category).toList(),
      );
});
