import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/cart_item.dart';
import '../../common/providers/catalog_providers.dart';
import '../../common/widgets/section_header.dart';
import '../../checkout/presentation/checkout_screen.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartItemsProvider);
    final total = ref.watch(cartItemsProvider.notifier).total;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
        child: Column(
          children: [
            SectionHeader(title: 'Panier (${cartItems.length})'),
            const SizedBox(height: 8),
            if (cartItems.isEmpty)
              const Expanded(
                child: Center(
                  child: Text(
                    'Votre panier est vide. Explorez la boutique pour ajouter des articles.',
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  itemBuilder: (_, index) =>
                      _CartItemTile(item: cartItems[index]),
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemCount: cartItems.length,
                ),
              ),
            if (cartItems.isNotEmpty)
              Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x11000000),
                      blurRadius: 20,
                      offset: Offset(0, -8),
                    ),
                  ],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Sous-total',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const Spacer(),
                        Text(
                          '€${total.toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        Text(
                          'Frais estimés',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Spacer(),
                        Text('€12.00'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          'Total',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const Spacer(),
                        Text(
                          '€${(total + 12).toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => Navigator.of(
                          context,
                        ).pushNamed(CheckoutScreen.routeName),
                        child: const Text('Commander'),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CartItemTile extends ConsumerWidget {
  const _CartItemTile({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              item.product.imageUrl,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.brand,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  item.product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: item.selectedColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('Taille ${item.selectedSize}'),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  _QuantityButton(
                    icon: Icons.remove,
                    onTap: () => ref
                        .read(cartItemsProvider.notifier)
                        .updateQuantity(item, -1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      '${item.quantity}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  _QuantityButton(
                    icon: Icons.add,
                    onTap: () => ref
                        .read(cartItemsProvider.notifier)
                        .updateQuantity(item, 1),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('€${item.total.toStringAsFixed(0)}'),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () =>
                    ref.read(cartItemsProvider.notifier).remove(item),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}
