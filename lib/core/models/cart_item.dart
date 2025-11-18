import 'package:flutter/material.dart';

import 'product.dart';

class CartItem {
  CartItem({
    required this.product,
    required this.quantity,
    required this.selectedColor,
    required this.selectedSize,
  });

  final Product product;
  int quantity;
  final Color selectedColor;
  final String selectedSize;

  double get total => quantity * product.price;

  CartItem copyWith({
    int? quantity,
    Color? selectedColor,
    String? selectedSize,
  }) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
    );
  }
}
