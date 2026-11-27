import 'package:isar_community/isar.dart';

import '../../domain/models/menu_item.dart';
part 'menu_item_isar.g.dart';

@collection
class MenuItemIsar {
  Id idIsar = Isar.autoIncrement;
  @Index(unique: true, replace: true)
  late String id;
  late String name;
  late int price;
  late bool available;
  String? imageUrl;
  @Index()
  String category = 'food';
  DateTime updatedAt = DateTime.now();

  static MenuItemIsar fromDomain(MenuItem item) => MenuItemIsar()
    ..id = item.id
    ..name = item.name
    ..price = item.price
    ..available = item.available
    ..imageUrl = item.imageUrl
    ..category = item.category;

  MenuItem toDomain() => MenuItem(
    id: id,
    name: name,
    price: price,
    available: available,
    imageUrl: imageUrl,
    category: category,
  );
}
