import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'login_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Daftar Akun')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text('Buat akun agar tugasmu tersimpan secara online.'),
            const SizedBox(height: 24),
            FormAkun(
              tombol: 'Daftar',
              kirim: (email, password) async {
                final navigator = Navigator.of(context);
                await auth.daftar(email, password);
                navigator.popUntil((r) => r.isFirst);
              },
            ),
          ],
        ),
      );
}
