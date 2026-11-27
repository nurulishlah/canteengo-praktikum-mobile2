import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/menu/data/local/menu_item_isar.dart';

class IsarDB {
  static Future<Isar>? _instance;
  static Future<Isar> instance() => _instance ??= _open();
  static Future<Isar> _open() async {
    final directory = kIsWeb
        ? 'isar'
        : (await getApplicationDocumentsDirectory()).path;
    return Isar.open(
      [MenuItemIsarSchema],
      directory: directory,
      inspector: false,
    );
  }
}
