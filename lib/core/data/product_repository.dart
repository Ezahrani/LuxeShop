import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product.dart';
import '../models/category.dart';
import '../models/cart_item.dart';
import '../services/firestore_service.dart';
import 'mock_data.dart' as mock;

class ProductRepository {
  ProductRepository({FirebaseFirestore? firestore})
    : _firestoreService = FirestoreService(
        firestore ?? FirebaseFirestore.instance,
      );

  final FirestoreService _firestoreService;

  Future<List<Product>> fetchProducts() async {
    try {
      final docs = await _firestoreService.fetchCollection('products');
      if (docs.isNotEmpty) {
        return docs
            .map((map) => Product.fromMap(map, map['id'] as String? ?? ''))
            .toList();
      }
    } catch (_) {
      // Firestore not configured yet, fallback to mocks.
    }
    return mock.products;
  }

  Future<List<ProductCategory>> fetchCategories() async {
    try {
      final docs = await _firestoreService.fetchCollection('categories');
      if (docs.isNotEmpty) {
        return docs
            .map(
              (map) => ProductCategory(
                id: map['id'] as String? ?? '',
                name: map['name'] as String? ?? 'Catégorie',
                icon: mock.categories.first.icon,
              ),
            )
            .toList();
      }
    } catch (_) {}
    return mock.categories;
  }

  List<CartItem> defaultCart() => mock.defaultCart;
}
