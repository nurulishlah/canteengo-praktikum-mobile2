import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../cart/domain/models/cart_item.dart';
import '../../../cart/presentation/controllers/cart_controller.dart';
import '../controllers/menu_controller.dart';
import '../../../../common/widgets/error_state.dart';
import '../../../../common/widgets/empty_state.dart';

import 'package:go_router/go_router.dart';

import '../../../../app/layout/breakpoints.dart';
import '../../../../app/theme/tokens.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key});

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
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
    final menu = ref.watch(filteredMenuProvider);
    final lastSync = ref.watch(menuLastSyncProvider);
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
                        selected:
                            ref.watch(menuCategoryProvider) ==
                            ({
                              'Semua': null,
                              'Makanan': 'food',
                              'Minuman': 'drink',
                            }[category]),
                        onSelected: (_) =>
                            ref.read(menuCategoryProvider.notifier).state = {
                              'Semua': null,
                              'Makanan': 'food',
                              'Minuman': 'drink',
                            }[category],
                      ),
                  ],
                ),
                Text(
                  lastSync == null
                      ? 'Belum ada sinkronisasi pada sesi ini'
                      : 'Sinkronisasi sesi ini: ${DateFormat('dd/MM/yyyy HH:mm').format(lastSync.toLocal())}',
                ),
                menu.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => ErrorState(
                    title: 'Gagal memuat menu',
                    onRetry: () =>
                        ref.read(menuControllerProvider.notifier).load(),
                  ),
                  data: (items) => items.isEmpty
                      ? const EmptyState(title: 'Menu kosong')
                      : GridView.count(
                          crossAxisCount: columns,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          mainAxisExtent:
                              150 * MediaQuery.textScalerOf(context).scale(1),
                          children: [
                            for (final item in items)
                              _MenuCard(
                                id: item.id,
                                title: item.name,
                                price: item.price,
                                available: item.available,
                              ),
                          ],
                        ),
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

class _MenuCard extends ConsumerWidget {
  const _MenuCard({
    required this.id,
    required this.title,
    required this.price,
    required this.available,
  });
  final String id;
  final String title;
  final int price;
  final bool available;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          Text('Rp $price'),
          if (!available) const Text('Tidak tersedia'),
          const Spacer(),
          Align(
            alignment: AlignmentDirectional.bottomEnd,
            child: IconButton(
              tooltip: available
                  ? 'Tambah $title ke keranjang'
                  : '$title tidak tersedia',
              icon: const Icon(Icons.add_shopping_cart_outlined),
              onPressed: !available
                  ? null
                  : () => ref
                        .read(cartProvider.notifier)
                        .add(CartItem(menuId: id, name: title, price: price)),
            ),
          ),
        ],
      ),
    ),
  );
}
