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
  test('category query reads only matching cached rows', () async {
    await Isar.initializeIsarCore(download: true);
    final dir = await Directory(Platform.environment['TMPDIR']!)
        .createTemp('category');
    final db = await Isar.open(
      [MenuItemIsarSchema],
      directory: dir.path,
      name: 'category',
      inspector: false,
    );
    try {
      final repo = IsarMenuRepo(
        db,
        Source(const [
          MenuItem(id: '1', name: 'Tea', price: 4, category: 'drink'),
          MenuItem(id: '2', name: 'Rice', price: 5),
        ]),
      );
      await repo.refresh();
      expect((await repo.fetchCategory('drink')).map((e) => e.name), ['Tea']);
      expect(await repo.fetchCategory('missing'), isEmpty);
    } finally {
      await db.close(deleteFromDisk: true);
      await dir.delete(recursive: true);
    }
  });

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
