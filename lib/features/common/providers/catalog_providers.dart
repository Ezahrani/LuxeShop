import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/product_repository.dart';
import '../../../core/models/cart_item.dart';
import '../../../core/models/category.dart';
import '../../../core/models/product.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

final categoriesProvider = FutureProvider<List<ProductCategory>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return repo.fetchCategories();
});

final productsProvider = FutureProvider<List<Product>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return repo.fetchProducts();
});

final featuredProductsProvider = FutureProvider<List<Product>>((ref) async {
  final products = await ref.watch(productsProvider.future);
  return products.where((p) => p.isNew).toList();
});

final cartItemsProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((
  ref,
) {
  final repo = ref.watch(productRepositoryProvider);
  return CartNotifier(initialItems: repo.defaultCart());
});

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier({List<CartItem>? initialItems}) : super(initialItems ?? []);

  void addProduct(
    Product product, {
    required Color color,
    required String size,
  }) {
    final existingIndex = state.indexWhere(
      (item) =>
          item.product.id == product.id &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );
    if (existingIndex != -1) {
      final updated = [...state];
      updated[existingIndex].quantity += 1;
      state = updated;
    } else {
      state = [
        ...state,
        CartItem(
          product: product,
          quantity: 1,
          selectedColor: color,
          selectedSize: size,
        ),
      ];
    }
  }

  void updateQuantity(CartItem item, int delta) {
    final updated = state.map((cartItem) {
      if (cartItem == item) {
        final newQuantity = (cartItem.quantity + delta).clamp(1, 99);
        return cartItem.copyWith(quantity: newQuantity);
      }
      return cartItem;
    }).toList();
    state = updated;
  }

  void remove(CartItem item) {
    state = state.where((cartItem) => cartItem != item).toList();
  }

  double get total => state.fold(0, (sum, item) => sum + item.total);
}
