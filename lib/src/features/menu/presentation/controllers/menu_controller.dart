import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repo/menu_repo.dart';
import '../../data/repo/menu_repo_factory.dart';
import '../../domain/models/menu_item.dart';

final menuRepoProvider = Provider<MenuRepo>(
  (ref) => createMenuRepo(FakeMenuRepo()),
);

class MenuController extends StateNotifier<AsyncValue<List<MenuItem>>> {
  MenuController(this.repo) : super(const AsyncValue.loading()) {
    load();
  }
  final MenuRepo repo;
  Future<void> load() async {
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(repo.fetchMenu);
    if (!mounted) return;
    state = result;
    if (result.hasValue && repo is RefreshableMenuRepo) {
      try {
        final fresh = await (repo as RefreshableMenuRepo).refresh();
        if (mounted) state = AsyncValue.data(fresh);
      } catch (_) {
        // Keep the cached data when revalidation fails.
      }
    }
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
