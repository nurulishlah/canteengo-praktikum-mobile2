import 'package:canteengo/src/features/menu/data/repo/memory_menu_repo.dart';
import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';
import 'package:flutter_test/flutter_test.dart';

class Source implements MenuRepo {
  int calls = 0;
  @override
  Future<List<MenuItem>> fetchMenu() async {
    calls++;
    return [MenuItem(id: '$calls', name: 'Tea', price: 1)];
  }
}

void main() {
  test('memory cache returns cached data until refreshed', () async {
    final source = Source();
    final repo = MemoryMenuRepo(source);
    expect((await repo.fetchMenu()).single.id, '1');
    expect((await repo.fetchMenu()).single.id, '1');
    expect((await repo.refresh()).single.id, '2');
  });
}
