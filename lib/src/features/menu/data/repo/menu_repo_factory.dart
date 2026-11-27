import 'menu_repo.dart';
import 'menu_repo_factory_native.dart'
    if (dart.library.js_interop) 'menu_repo_factory_web.dart'
    as platform;

MenuRepo createMenuRepo(MenuRepo source) => platform.createMenuRepo(source);
