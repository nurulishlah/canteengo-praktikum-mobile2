import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repo/menu_repo.dart';
import '../../data/repo/menu_repo_factory.dart';
import '../../domain/models/menu_item.dart';
import '../../domain/usecases/refresh_menu.dart';

final menuRepoProvider = Provider<MenuRepo>(
  (ref) => createMenuRepo(FakeMenuRepo()),
);

class MenuController extends StateNotifier<AsyncValue<List<MenuItem>>> {
  MenuController(MenuRepo repo, [this.onSync])
    : useCase = RefreshMenu(repo),
      super(const AsyncValue.loading()) {
    load();
  }
  final RefreshMenu useCase;
  final void Function(DateTime)? onSync;
  Future<void> load() async {
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(useCase.load);
    if (!mounted) return;
    state = result;
    if (result.hasValue) {
      try {
        final fresh = await useCase.revalidate();
        if (mounted && fresh != null) {
          state = AsyncValue.data(fresh);
          onSync?.call(DateTime.now());
        }
      } catch (_) {
        // Keep the cached data when revalidation fails.
      }
    }
  }
}

final menuLastSyncProvider = StateProvider<DateTime?>((ref) => null);

final menuControllerProvider =
    StateNotifierProvider<MenuController, AsyncValue<List<MenuItem>>>(
      (ref) => MenuController(
        ref.watch(menuRepoProvider),
        (time) => ref.read(menuLastSyncProvider.notifier).state = time,
      ),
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
