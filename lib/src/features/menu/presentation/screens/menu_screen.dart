import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/layout/breakpoints.dart';
import '../../../../app/theme/tokens.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String selected = 'Semua';

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width < Breakpoints.tablet
        ? 2
        : width < Breakpoints.desktop
        ? 3
        : width > 1400
        ? 5
        : 4;
    const items = [
      ('Nasi Goreng', 20000),
      ('Mie Ayam', 18000),
      ('Es Teh Manis', 6000),
      ('Ayam Geprek', 22000),
    ];
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            expandedHeight: 100,
            flexibleSpace: FlexibleSpaceBar(title: Text('CanteenGo — Menu')),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(Tokens.l),
            sliver: SliverList.list(
              children: [
                Wrap(
                  spacing: Tokens.s,
                  children: [
                    for (final category in ['Semua', 'Makanan', 'Minuman'])
                      ChoiceChip(
                        label: Text(category),
                        selected: selected == category,
                        onSelected: (_) => setState(() => selected = category),
                      ),
                  ],
                ),
                GridView.count(
                  crossAxisCount: columns,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent:
                      150 * MediaQuery.textScalerOf(context).scale(1),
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
            alignment: AlignmentDirectional.bottomEnd,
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
