import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/theme/luxe_theme.dart';
import 'features/navigation/presentation/shell_screen.dart';
import 'features/product/presentation/product_detail_screen.dart';
import 'features/checkout/presentation/checkout_screen.dart';
import 'core/models/product.dart';

class LuxeShopApp extends StatelessWidget {
  const LuxeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Luxe Shop',
        theme: LuxeTheme.lightTheme,
        onGenerateRoute: (settings) {
          if (settings.name == CheckoutScreen.routeName) {
            return MaterialPageRoute<void>(
              builder: (_) => const CheckoutScreen(),
              settings: settings,
            );
          }
          if (settings.name == ProductDetailScreen.routeName &&
              settings.arguments is Product) {
            return MaterialPageRoute<void>(
              builder: (_) =>
                  ProductDetailScreen(product: settings.arguments! as Product),
              settings: settings,
            );
          }
          return MaterialPageRoute<void>(
            builder: (_) => const ShellScreen(),
            settings: settings,
          );
        },
      ),
    );
  }
}
