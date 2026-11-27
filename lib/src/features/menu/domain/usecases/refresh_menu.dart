import '../../data/repo/menu_repo.dart';
import '../models/menu_item.dart';

/// Load cached data first, then optionally revalidate without hiding it.
class RefreshMenu {
  RefreshMenu(this.repo);
  final MenuRepo repo;
  Future<List<MenuItem>> load() => repo.fetchMenu();
  Future<List<MenuItem>?> revalidate() async {
    final current = repo;
    if (current is RefreshableMenuRepo) return current.refresh();
    return null;
  }
}
