import 'package:canteengo/src/features/menu/data/local/menu_item_isar.dart';
import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('local mapping preserves menu fields', () {
    const item = MenuItem(
      id: 'm1',
      name: 'Tea',
      price: 5000,
      available: false,
      category: 'drink',
      imageUrl: 'image',
    );
    expect(MenuItemIsar.fromDomain(item).toDomain(), item);
  });
}
