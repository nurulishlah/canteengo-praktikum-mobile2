import '../../domain/models/menu_item.dart';

class MenuItemDto {
  const MenuItemDto(
    this.id,
    this.name,
    this.price,
    this.available,
    this.imageUrl,
    this.category,
  );
  final String id;
  final String name;
  final int price;
  final bool available;
  final String? imageUrl;
  final String category;

  factory MenuItemDto.fromSupabase(Map<String, dynamic> row) => MenuItemDto(
    row['id'] as String,
    row['name'] as String,
    row['price'] as int,
    row['available'] as bool,
    row['image_url'] as String?,
    row['category'] as String,
  );
  MenuItem toDomain() => MenuItem(
    id: id,
    name: name,
    price: price,
    available: available,
    imageUrl: imageUrl,
    category: category,
  );
}
