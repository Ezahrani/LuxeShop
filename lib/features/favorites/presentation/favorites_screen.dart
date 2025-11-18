import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../common/providers/catalog_providers.dart';
import '../../common/providers/favorites_provider.dart';
import '../../product/presentation/widgets/product_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);
    final productsAsync = ref.watch(productsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Vos favoris',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: productsAsync.when(
                data: (products) {
                  final liked = products
                      .where((p) => favorites.contains(p.id))
                      .toList();
                  if (liked.isEmpty) {
                    return const Center(
                      child: Text('Ajoutez vos coups de cœur.'),
                    );
                  }
                  return GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: 280,
                        ),
                    itemCount: liked.length,
                    itemBuilder: (_, index) =>
                        ProductCard(product: liked[index]),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, __) => const Center(
                  child: Text('Impossible d’afficher vos favoris.'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
