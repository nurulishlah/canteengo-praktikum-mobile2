import 'memory_menu_repo.dart';
import 'menu_repo.dart';

MenuRepo createMenuRepo(MenuRepo source) => MemoryMenuRepo(source);
