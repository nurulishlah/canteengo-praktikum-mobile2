import 'package:canteengo/src/features/menu/data/dto/menu_item_dto.dart';
import 'package:canteengo/src/features/menu/data/repo/menu_repo.dart';
import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';
import 'package:canteengo/src/features/menu/domain/usecases/refresh_menu.dart';
import 'package:flutter_test/flutter_test.dart';

class Repo implements RefreshableMenuRepo {
  @override
  Future<List<MenuItem>> fetchMenu() async => const [
    MenuItem(id: 'cached', name: 'Tea', price: 1),
  ];
  @override
  Future<List<MenuItem>> refresh() async => const [
    MenuItem(id: 'fresh', name: 'Tea', price: 2),
  ];
}

void main() {
  test('DTO maps snake case backend values to domain', () {
    final item = MenuItemDto.fromSupabase({
      'id': '1',
      'name': 'Tea',
      'price': 3,
      'available': false,
      'image_url': 'url',
      'category': 'drink',
    }).toDomain();
    expect(item.imageUrl, 'url');
    expect(item.available, false);
    expect(item.category, 'drink');
  });
  test('use case keeps cache load separate from revalidation', () async {
    final useCase = RefreshMenu(Repo());
    expect((await useCase.load()).single.id, 'cached');
    expect((await useCase.revalidate())!.single.id, 'fresh');
  });
}
