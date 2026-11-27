import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/models/menu_item.dart';
import 'menu_repo.dart';

class SupabaseMenuRepo implements MenuRepo {
  SupabaseMenuRepo(this.client);
  final SupabaseClient client;

  @override
  Future<List<MenuItem>> fetchMenu() async {
    final rows = await client
        .from('menu_items')
        .select('id,name,price,available,image_url,category')
        .order('name', ascending: true);
    return rows
        .map(
          (row) => MenuItem(
            id: row['id'] as String,
            name: row['name'] as String,
            price: row['price'] as int,
            available: row['available'] as bool,
            imageUrl: row['image_url'] as String?,
            category: row['category'] as String,
          ),
        )
        .toList();
  }
}
