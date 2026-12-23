import 'package:flutter/foundation.dart';

class Akun {
  final String uid, email;
  const Akun(this.uid, this.email);
}

class AuthGagal implements Exception {
  final String pesan;
  const AuthGagal(this.pesan);
}

abstract class AuthService {
  final ValueNotifier<Akun?> akun = ValueNotifier(null);
  Future<void> masuk(String email, String password);
  Future<void> daftar(String email, String password);
  Future<void> keluar();
}

/// Mode demo: akun disimpan di memori.
class DemoAuthService extends AuthService {
  final _akunTerdaftar = {'demo@beresin.id': '123456'};

  @override
  Future<void> masuk(String email, String password) async {
    if (_akunTerdaftar[email] != password) {
      throw const AuthGagal('Email atau password salah');
    }
    akun.value = Akun(email, email);
  }

  @override
  Future<void> daftar(String email, String password) async {
    if (_akunTerdaftar.containsKey(email)) {
      throw const AuthGagal('Email sudah terdaftar');
    }
    _akunTerdaftar[email] = password;
    akun.value = Akun(email, email);
  }

  @override
  Future<void> keluar() async => akun.value = null;
}

// Sprint 2: diganti Firebase Authentication.
AuthService auth = DemoAuthService();
