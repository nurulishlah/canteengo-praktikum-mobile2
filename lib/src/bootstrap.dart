import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'features/menu/data/repo/menu_repo_factory.dart';
import 'features/menu/data/repo/supabase_menu_repo.dart';
import 'features/menu/presentation/controllers/menu_controller.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment('SUPABASE_URL');
  const key = String.fromEnvironment('SUPABASE_ANON_KEY');
  if (url.isEmpty != key.isEmpty) {
    throw StateError(
      'Set both SUPABASE_URL and SUPABASE_ANON_KEY, or neither.',
    );
  }
  if (url.isNotEmpty) {
    await Supabase.initialize(url: url, anonKey: key);
    runApp(
      ProviderScope(
        overrides: [
          menuRepoProvider.overrideWithValue(
            createMenuRepo(SupabaseMenuRepo(Supabase.instance.client)),
          ),
        ],
        child: const CanteenGoApp(),
      ),
    );
  } else {
    runApp(const ProviderScope(child: CanteenGoApp()));
  }
}
