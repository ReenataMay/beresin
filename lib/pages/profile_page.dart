import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 24),
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: warna.primaryContainer,
              child: Icon(Icons.person,
                  size: 48, color: warna.onPrimaryContainer),
            ),
          ),
          const SizedBox(height: 16),
          Text(auth.akun.value?.email ?? '',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 32),
          OutlinedButton(onPressed: auth.keluar, child: const Text('Logout')),
        ],
      ),
    );
  }
}
