import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.categoryId,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.gallery,
    required this.colors,
    required this.sizes,
    required this.description,
    required this.tags,
    this.isNew = false,
  });

  final String id;
  final String name;
  final String brand;
  final String categoryId;
  final double price;
  final double rating;
  final String imageUrl;
  final List<String> gallery;
  final List<Color> colors;
  final List<String> sizes;
  final String description;
  final List<String> tags;
  final bool isNew;

  Product copyWith({
    String? id,
    String? name,
    String? brand,
    String? categoryId,
    double? price,
    double? rating,
    String? imageUrl,
    List<String>? gallery,
    List<Color>? colors,
    List<String>? sizes,
    String? description,
    List<String>? tags,
    bool? isNew,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      categoryId: categoryId ?? this.categoryId,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      imageUrl: imageUrl ?? this.imageUrl,
      gallery: gallery ?? this.gallery,
      colors: colors ?? this.colors,
      sizes: sizes ?? this.sizes,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      isNew: isNew ?? this.isNew,
    );
  }

  factory Product.fromMap(Map<String, dynamic> map, String id) {
    final colorValues = (map['colors'] as List<dynamic>? ?? [])
        .map((value) => Color(int.parse(value.toString(), radix: 16)))
        .toList();

    return Product(
      id: id,
      name: map['name'] as String? ?? 'Produit',
      brand: map['brand'] as String? ?? 'Studio',
      categoryId: map['categoryId'] as String? ?? 'c1',
      price: (map['price'] as num?)?.toDouble() ?? 0,
      rating: (map['rating'] as num?)?.toDouble() ?? 4.5,
      imageUrl: map['imageUrl'] as String? ?? '',
      gallery: (map['gallery'] as List<dynamic>? ?? []).cast<String>(),
      colors: colorValues.isEmpty ? [const Color(0xFF1B1B1F)] : colorValues,
      sizes: (map['sizes'] as List<dynamic>? ?? const ['M']).cast<String>(),
      description: map['description'] as String? ?? '',
      tags: (map['tags'] as List<dynamic>? ?? []).cast<String>(),
      isNew: map['isNew'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'brand': brand,
      'categoryId': categoryId,
      'price': price,
      'rating': rating,
      'imageUrl': imageUrl,
      'gallery': gallery,
      'colors': colors.map((color) => color.value.toRadixString(16)).toList(),
      'sizes': sizes,
      'description': description,
      'tags': tags,
      'isNew': isNew,
    };
  }
}
