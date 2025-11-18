import 'package:flutter/material.dart';

import '../models/product.dart';
import '../models/category.dart';
import '../models/cart_item.dart';

final categories = <ProductCategory>[
  const ProductCategory(id: 'c1', name: 'Vêtements', icon: Icons.checkroom),
  const ProductCategory(
    id: 'c2',
    name: 'Chaussures',
    icon: Icons.directions_run,
  ),
  const ProductCategory(id: 'c3', name: 'Sacs', icon: Icons.shopping_bag),
  const ProductCategory(id: 'c4', name: 'Accessoires', icon: Icons.watch),
  const ProductCategory(id: 'c5', name: 'Électronique', icon: Icons.headphones),
  const ProductCategory(id: 'c6', name: 'Bijoux', icon: Icons.diamond),
];

final products = <Product>[
  Product(
    id: 'p1',
    name: 'Manteau laine premium',
    brand: 'Nordic Studio',
    categoryId: 'c1',
    price: 249.0,
    rating: 4.8,
    imageUrl:
        'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=900&q=80',
    gallery: const [
      'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=900&q=80',
      'https://images.unsplash.com/photo-1521572166897-5ea0c70473a0?auto=format&fit=crop&w=900&q=80',
      'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?auto=format&fit=crop&w=900&q=80',
    ],
    colors: const [Color(0xFF2F2E41), Color(0xFF8D6E63), Color(0xFFC0C0C0)],
    sizes: const ['S', 'M', 'L', 'XL'],
    description:
        'Manteau long en laine italienne, doublure soie, coupe droite oversize inspirée des silhouettes scandinaves.',
    tags: const ['Nouveauté', 'Hiver', 'Premium'],
    isNew: true,
  ),
  Product(
    id: 'p2',
    name: 'Sneakers Soul Runner',
    brand: 'Atelier 52',
    categoryId: 'c2',
    price: 189.0,
    rating: 4.6,
    imageUrl:
        'https://images.unsplash.com/photo-1528701800489-20be3c40b58b?auto=format&fit=crop&w=900&q=80',
    gallery: const [
      'https://images.unsplash.com/photo-1528701800489-20be3c40b58b?auto=format&fit=crop&w=900&q=80',
      'https://images.unsplash.com/photo-1491553895911-0055eca6402d?auto=format&fit=crop&w=900&q=80',
    ],
    colors: const [Color(0xFFF6F6F6), Color(0xFF1B1B1F), Color(0xFFAA2E41)],
    sizes: const ['38', '39', '40', '41', '42', '43'],
    description:
        'Sneakers minimalistes en cuir grainé et mesh technique. Semelle Vibram et mousse à mémoire de forme.',
    tags: const ['Lifestyle', 'Running'],
  ),
  Product(
    id: 'p3',
    name: 'Sac en cuir Ravenna',
    brand: 'Maison Étreinte',
    categoryId: 'c3',
    price: 329.0,
    rating: 4.9,
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=900&q=80',
    gallery: const [
      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=900&q=80',
      'https://images.unsplash.com/photo-1543294001-f7cd5d7fb516?auto=format&fit=crop&w=900&q=80',
    ],
    colors: const [Color(0xFF2C1A12), Color(0xFFE0C097), Color(0xFF1B1B1F)],
    sizes: const ['Taille unique'],
    description:
        'Sac sceau en cuir pleine fleur tanné végétal. Bandoulière ajustable, finitions métalliques champagne.',
    tags: const ['Classique', 'Artisanat'],
  ),
  Product(
    id: 'p4',
    name: 'Casque Vienna Wireless',
    brand: 'Arc Audio',
    categoryId: 'c5',
    price: 279.0,
    rating: 4.7,
    imageUrl:
        'https://images.unsplash.com/photo-1484704849700-f032a568e944?auto=format&fit=crop&w=900&q=80',
    gallery: const [
      'https://images.unsplash.com/photo-1484704849700-f032a568e944?auto=format&fit=crop&w=900&q=80',
      'https://images.unsplash.com/photo-1518441902117-f59c8977e4b2?auto=format&fit=crop&w=900&q=80',
    ],
    colors: const [Color(0xFF111216), Color(0xFF5D4037), Color(0xFFEEEEEE)],
    sizes: const ['Taille unique'],
    description:
        'Casque circum-aural en aluminium brossé, réduction active de bruit et 32h d’autonomie.',
    tags: const ['Audio', 'Premium'],
    isNew: true,
  ),
  Product(
    id: 'p5',
    name: 'Bague Ruby Halo',
    brand: 'Atelier Novae',
    categoryId: 'c6',
    price: 459.0,
    rating: 4.9,
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=900&q=80',
    gallery: const [
      'https://images.unsplash.com/photo-1522312346375-d1a52e2b99b3?auto=format&fit=crop&w=900&q=80',
      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=900&q=80',
    ],
    colors: const [Color(0xFFE53935), Color(0xFFFDD835)],
    sizes: const ['50', '52', '54', '56'],
    description:
        'Or rose 18 carats, rubis mozambicain et halo de diamants VS. Pièce signature fabriquée à Paris.',
    tags: const ['Bijoux', 'Iconique'],
  ),
  Product(
    id: 'p6',
    name: 'Trench Signature',
    brand: 'Studio Lune',
    categoryId: 'c1',
    price: 289.0,
    rating: 4.5,
    imageUrl:
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=900&q=80',
    gallery: const [
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=900&q=80',
      'https://images.unsplash.com/photo-1521572106900-3a6694fb2f61?auto=format&fit=crop&w=900&q=80',
    ],
    colors: const [Color(0xFFF5E0C3), Color(0xFF2F2E41)],
    sizes: const ['XS', 'S', 'M', 'L'],
    description:
        'Trench mi-long ceinturé, toile technique déperlante et boutons en corne. Une silhouette intemporelle.',
    tags: const ['Capsule', 'Best-seller'],
  ),
];

final defaultCart = <CartItem>[
  CartItem(
    product: products[1],
    quantity: 1,
    selectedColor: products[1].colors.first,
    selectedSize: products[1].sizes[2],
  ),
];
