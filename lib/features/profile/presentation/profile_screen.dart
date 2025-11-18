import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profil', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundImage: NetworkImage(
                    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=200&q=60',
                  ),
                ),
                title: const Text('Ayoub Belaid'),
                subtitle: const Text('ayoub@example.com'),
                trailing: TextButton(onPressed: () {}, child: const Text('Modifier')),
              ),
            ),
            const SizedBox(height: 24),
            const _ProfileTile(icon: Icons.location_on_outlined, title: 'Adresses enregistrées'),
            const _ProfileTile(icon: Icons.history, title: 'Historique de commandes'),
            const _ProfileTile(icon: Icons.credit_card, title: 'Moyens de paiement'),
            const _ProfileTile(icon: Icons.notifications_outlined, title: 'Notifications'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                child: const Text('Se déconnecter'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
