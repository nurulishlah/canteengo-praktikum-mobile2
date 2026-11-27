import 'package:canteengo/src/features/menu/data/repo/supabase_menu_repo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('category request applies a backend equality filter', () async {
    final httpClient = MockClient((request) async {
      expect(request.url.queryParameters['category'], 'eq.drink');
      return http.Response(
        '[]',
        200,
        headers: {'content-type': 'application/json'},
        request: request,
      );
    });
    final client = SupabaseClient(
      'https://example.supabase.co',
      'anon',
      httpClient: httpClient,
    );
    expect(await SupabaseMenuRepo(client).fetchCategory('drink'), isEmpty);
    client.dispose();
  });

  test('maps ordered backend rows and propagates failed requests', () async {
    var fail = false;
    final httpClient = MockClient((request) async {
      expect(request.url.path, '/rest/v1/menu_items');
      expect(request.url.queryParameters['order'], 'name.asc.nullslast');
      if (fail) {
        return http.Response('{"message":"denied"}', 403, request: request);
      }
      return http.Response(
        '[{"id":"1","name":"Tea","price":5000,"available":true,"image_url":null,"category":"drink"}]',
        200,
        headers: {'content-type': 'application/json'},
        request: request,
      );
    });
    final client = SupabaseClient(
      'https://example.supabase.co',
      'anon',
      httpClient: httpClient,
    );
    final repo = SupabaseMenuRepo(client);
    final menu = await repo.fetchMenu();
    expect(menu.single.category, 'drink');
    expect(menu.single.price, 5000);
    fail = true;
    await expectLater(repo.fetchMenu(), throwsA(isA<PostgrestException>()));
    client.dispose();
  });
}
