# LuxeShop

Application e-commerce premium construite avec **Flutter** et **Firebase**. Elle reprend l'expérience d'une boutique haut de gamme : hero banners, filtres avancés, favoris, fiches produits détaillées, panier intelligent et checkout multi-étapes.

## Fonctionnalités principales
- Design minimaliste (Google Fonts, cartes arrondies, filtres chips).
- Catalogue multi-catégories avec données mockées (photos réelles Unsplash).
- Recherche, favoris, panier dynamique, fiche produit (variantes couleurs/tailles).
- Checkout avec adresse, livraison, paiement et résumé.
- Architecture modulable basée sur Riverpod + dépôt (prête pour Firestore).

## Démarrage
```bash
flutter pub get
flutter run -d chrome          # ou windows/android/ios suivant besoin
```

## Configuration Firebase
1. Créer un projet Firebase et exécuter `flutterfire configure` (web + desktop/mobile).
2. Remplacer `lib/firebase_options.dart` par celui généré.
3. (Optionnel) Alimenter les collections `products` et `categories` dans Firestore pour remplacer les mocks.

## Structure
- `lib/core`: thèmes, modèles, services, données mock.
- `lib/features`: navigation, écrans (home, search, product, cart, checkout, favorites, profile).

## Scripts utiles
- `dart format lib` pour formater.
- `flutter test` (tests à ajouter selon besoins).

## Licence
Projet privé © 2025.
