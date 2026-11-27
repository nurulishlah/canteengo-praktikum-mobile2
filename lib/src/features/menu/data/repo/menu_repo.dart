import 'package:canteengo/src/features/menu/domain/models/menu_item.dart';

abstract class MenuRepo {
  Future<List<MenuItem>> fetchMenu();
}

abstract class RefreshableMenuRepo implements MenuRepo {
  Future<List<MenuItem>> refresh();
}

class FakeMenuRepo implements MenuRepo {
  @override
  Future<List<MenuItem>> fetchMenu() async {
    await Future.delayed(const Duration(milliseconds: 350)); // simulasi load
    return const [
      MenuItem(id: 'm1', name: 'Nasi Goreng', price: 20000),
      MenuItem(id: 'm2', name: 'Mie Ayam', price: 18000),
      MenuItem(id: 'm3', name: 'Es Teh Manis', price: 6000, category: 'drink'),
    ];
  }
}
