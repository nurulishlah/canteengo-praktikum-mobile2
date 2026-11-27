import '../../domain/models/menu_item.dart';
import 'menu_repo.dart';

/// Volatile fallback: data is lost when the browser page is reloaded.
class MemoryMenuRepo implements RefreshableMenuRepo {
  MemoryMenuRepo(this.source);
  final MenuRepo source;
  List<MenuItem>? _cached;

  @override
  Future<List<MenuItem>> fetchMenu() async => _cached ?? await refresh();

  @override
  Future<List<MenuItem>> refresh() async => _cached = await source.fetchMenu();
}
