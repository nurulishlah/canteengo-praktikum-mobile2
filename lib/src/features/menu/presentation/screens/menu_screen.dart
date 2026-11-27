import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width < 600
        ? 2
        : width < 1024
        ? 3
        : 4;
    const items = [
      ('Nasi Goreng', 20000),
      ('Mie Ayam', 18000),
      ('Es Teh Manis', 6000),
      ('Ayam Geprek', 22000),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('CanteenGo — Menu')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GridView.count(
            crossAxisCount: columns,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              for (final item in items)
                _MenuCard(title: item.$1, price: item.$2),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            children: [
              FilledButton(
                onPressed: () => context.goNamed('cart'),
                child: const Text('Ke Keranjang'),
              ),
              OutlinedButton(
                onPressed: () => context.goNamed('orders'),
                child: const Text('Lihat Pesanan'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.title, required this.price});
  final String title;
  final int price;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          Text('Rp $price'),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: IconButton(
              tooltip: 'Tambah $title ke keranjang',
              icon: const Icon(Icons.add_shopping_cart_outlined),
              onPressed: () {}, // state akan dihubungkan pada praktikum 3
            ),
          ),
        ],
      ),
    ),
  );
}
