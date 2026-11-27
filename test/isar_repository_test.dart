import 'dart:io';

import 'package:canteengo/src/features/menu/data/local/menu_item_isar.dart';
import 'package:canteengo/src/features/menu/data/repo/isar_menu_repo.dart';
import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';

class Source implements MenuRepo {
  Source(this.items);
  final List<MenuItem> items;
  @override
  Future<List<MenuItem>> fetchMenu() async => items;
}

void main() {
  test('refresh persists data and replaces removed entries', () async {
    await Isar.initializeIsarCore(download: true);
    final dir = await Directory(Platform.environment['TMPDIR']!)
        .createTemp('canteengo_isar_test');
    final db = await Isar.open(
      [MenuItemIsarSchema],
      directory: dir.path,
      name: 'test',
      inspector: false,
    );
    try {
      final first = IsarMenuRepo(
        db,
        Source(const [MenuItem(id: '1', name: 'Tea', price: 4)]),
      );
      await first.refresh();
      expect((await first.fetchMenu()).single.name, 'Tea');
      final second = IsarMenuRepo(
        db,
        Source(const [MenuItem(id: '2', name: 'Coffee', price: 5)]),
      );
      await second.refresh();
      expect((await second.fetchMenu()).single.name, 'Coffee');
    } finally {
      await db.close(deleteFromDisk: true);
      await dir.delete(recursive: true);
    }
  });
}
