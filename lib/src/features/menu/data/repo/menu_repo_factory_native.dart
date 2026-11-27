import '../../../../core/storage/isar_db.dart';
import 'isar_menu_repo.dart';
import 'menu_repo.dart';

MenuRepo createMenuRepo(MenuRepo source) =>
    LazyIsarMenuRepo(IsarDB.instance, source);
