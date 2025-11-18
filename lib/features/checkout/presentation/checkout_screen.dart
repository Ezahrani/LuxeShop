import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  static const routeName = '/checkout';

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _shippingIndex = 0;
  int _paymentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finaliser ma commande'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            const _SectionTitle(text: 'Adresse de livraison'),
            _InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Ayoub Belaid',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Text('18 Rue Oberkampf, 75011 Paris'),
                  SizedBox(height: 4),
                  Text('+33 6 52 41 90 17'),
                ],
              ),
              action: TextButton(
                onPressed: () {},
                child: const Text('Modifier'),
              ),
            ),
            const SizedBox(height: 24),
            const _SectionTitle(text: 'Mode de livraison'),
            _InfoCard(
              child: Column(
                children: List.generate(_shippingMethods.length, (index) {
                  final method = _shippingMethods[index];
                  final selected = _shippingIndex == index;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Radio<int>(
                      value: index,
                      groupValue: _shippingIndex,
                      onChanged: (value) =>
                          setState(() => _shippingIndex = value ?? 0),
                    ),
                    title: Text(method.title),
                    subtitle: Text(method.subtitle),
                    trailing: Text('€${method.price.toStringAsFixed(2)}'),
                    selected: selected,
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),
            const _SectionTitle(text: 'Paiement'),
            _InfoCard(
              child: Column(
                children: List.generate(_paymentMethods.length, (index) {
                  final method = _paymentMethods[index];
                  final selected = _paymentIndex == index;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Radio<int>(
                      value: index,
                      groupValue: _paymentIndex,
                      onChanged: (value) =>
                          setState(() => _paymentIndex = value ?? 0),
                    ),
                    title: Row(
                      children: [
                        Image.network(
                          method.logoUrl,
                          width: 36,
                          height: 24,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 12),
                        Text(method.title),
                      ],
                    ),
                    subtitle: Text(method.subtitle),
                    selected: selected,
                  );
                }),
              ),
              action: TextButton(
                onPressed: () {},
                child: const Text('Ajouter une carte'),
              ),
            ),
            const SizedBox(height: 24),
            const _SectionTitle(text: 'Résumé'),
            _InfoCard(
              child: Column(
                children: const [
                  _SummaryRow(label: 'Sous-total', value: '€640.00'),
                  _SummaryRow(label: 'Livraison', value: '€12.00'),
                  Divider(),
                  _SummaryRow(
                    label: 'Total à payer',
                    value: '€652.00',
                    emphasize: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x11000000),
              blurRadius: 20,
              offset: Offset(0, -8),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: const [
                  Text('Montant', style: TextStyle(color: Colors.grey)),
                  Spacer(),
                  Text(
                    '€652.00',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Commande confirmée'),
                        content: const Text(
                          'Merci pour votre achat. Vous recevrez une confirmation par email.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(
                              context,
                            ).popUntil((route) => route.isFirst),
                            child: const Text('Ok'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Payer maintenant'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.titleMedium);
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.child, this.action});

  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            child,
            if (action != null) ...[
              const SizedBox(height: 12),
              Align(alignment: Alignment.centerRight, child: action!),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final textStyle = emphasize
        ? Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
          ),
          const Spacer(),
          Text(value, style: textStyle),
        ],
      ),
    );
  }
}

class _ShippingMethod {
  const _ShippingMethod({
    required this.title,
    required this.subtitle,
    required this.price,
  });

  final String title;
  final String subtitle;
  final double price;
}

const _shippingMethods = [
  _ShippingMethod(title: 'Standard', subtitle: '3-5 jours ouvrés', price: 6.90),
  _ShippingMethod(
    title: 'Express',
    subtitle: 'Livré demain avant 13h',
    price: 12.00,
  ),
  _ShippingMethod(
    title: 'Click & Collect',
    subtitle: 'Gratuit - Boutique Marais',
    price: 0,
  ),
];

class _PaymentMethod {
  const _PaymentMethod({
    required this.title,
    required this.subtitle,
    required this.logoUrl,
  });

  final String title;
  final String subtitle;
  final String logoUrl;
}

const _paymentMethods = [
  _PaymentMethod(
    title: 'Visa **** 2448',
    subtitle: 'Expire 09/27',
    logoUrl:
        'https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png',
  ),
  _PaymentMethod(
    title: 'Mastercard **** 9088',
    subtitle: 'Expire 02/28',
    logoUrl:
        'https://upload.wikimedia.org/wikipedia/commons/0/04/Mastercard-logo.png',
  ),
  _PaymentMethod(
    title: 'PayPal',
    subtitle: 'ayoub@example.com',
    logoUrl: 'https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal.svg',
  ),
];
