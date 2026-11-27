import 'package:isar_community/isar.dart';

import '../../domain/models/menu_item.dart';
import '../local/menu_item_isar.dart';
import 'menu_repo.dart';

class IsarMenuRepo implements RefreshableMenuRepo {
  IsarMenuRepo(this.db, this.source);
  final Isar db;
  final MenuRepo source;

  @override
  Future<List<MenuItem>> fetchMenu() async {
    final cached = await db.menuItemIsars.where().findAll();
    if (cached.isEmpty) return refresh();
    return cached.map((item) => item.toDomain()).toList();
  }

  /// Query the cached collection using its category index.
  Future<List<MenuItem>> fetchCategory(String category) async {
    final items = await db.menuItemIsars
        .where()
        .categoryEqualTo(category)
        .findAll();
    return items.map((item) => item.toDomain()).toList();
  }

  @override
  Future<List<MenuItem>> refresh() async {
    final items = await source.fetchMenu();
    await db.writeTxn(() async {
      await db.menuItemIsars.clear();
      await db.menuItemIsars.putAll(
        items.map(MenuItemIsar.fromDomain).toList(),
      );
    });
    return items;
  }
}

class LazyIsarMenuRepo implements RefreshableMenuRepo {
  LazyIsarMenuRepo(this.database, this.source);
  final Future<Isar> Function() database;
  final MenuRepo source;
  Future<IsarMenuRepo> _repo() async => IsarMenuRepo(await database(), source);
  @override
  Future<List<MenuItem>> fetchMenu() async => (await _repo()).fetchMenu();
  @override
  Future<List<MenuItem>> refresh() async => (await _repo()).refresh();
}
