import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'register_page.dart';

String? cekEmail(String? v) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '')
        ? null
        : 'Email tidak valid';

String? cekPassword(String? v) =>
    (v?.length ?? 0) >= 6 ? null : 'Minimal 6 karakter';

/// Formulir email + password untuk login dan daftar.
class FormAkun extends StatefulWidget {
  final String tombol;
  final Future<void> Function(String email, String password) kirim;
  const FormAkun({super.key, required this.tombol, required this.kirim});

  @override
  State<FormAkun> createState() => _FormAkunState();
}

class _FormAkunState extends State<FormAkun> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _proses = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _kirim() async {
    if (!_form.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _proses = true);
    try {
      await widget.kirim(_email.text.trim(), _password.text);
    } on AuthGagal catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.pesan)));
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  @override
  Widget build(BuildContext context) => Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: cekEmail,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
              validator: cekPassword,
              onFieldSubmitted: (_) => _kirim(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _proses ? null : _kirim,
              child: Text(widget.tombol),
            ),
          ],
        ),
      );
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: tema.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(Icons.check,
                      size: 44, color: tema.colorScheme.onPrimaryContainer),
                ),
                const SizedBox(height: 12),
                Text('Beresin', style: tema.textTheme.headlineLarge),
                const Text('Catat tugas, lalu bereskan.'),
                const SizedBox(height: 32),
                FormAkun(tombol: 'Masuk', kirim: auth.masuk),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const RegisterPage())),
                  child: const Text('Belum punya akun? Daftar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
