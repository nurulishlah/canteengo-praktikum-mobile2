import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/models/menu_item.dart';
import 'menu_repo.dart';
import '../dto/menu_item_dto.dart';

class SupabaseMenuRepo implements MenuRepo {
  SupabaseMenuRepo(this.client);
  final SupabaseClient client;

  Future<List<MenuItem>> fetchCategory(String category) async {
    final rows = await client
        .from('menu_items')
        .select('id,name,price,available,image_url,category')
        .eq('category', category)
        .order('name', ascending: true);
    return rows.map((row) => MenuItemDto.fromSupabase(row).toDomain()).toList();
  }

  @override
  Future<List<MenuItem>> fetchMenu() async {
    final rows = await client
        .from('menu_items')
        .select('id,name,price,available,image_url,category')
        .order('name', ascending: true);
    return rows.map((row) => MenuItemDto.fromSupabase(row).toDomain()).toList();
  }
}
