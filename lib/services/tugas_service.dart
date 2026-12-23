import 'package:flutter/foundation.dart';

import '../models/tugas.dart';
import 'auth_service.dart';

/// CRUD tugas milik akun yang sedang login.
abstract class TugasService {
  final ValueNotifier<List<Tugas>> daftar = ValueNotifier(const []);
  final ValueNotifier<String?> galat = ValueNotifier(null);

  /// Tambah jika id kosong, ubah jika sudah ada.
  void simpan(Tugas tugas);
  void hapus(String id);
}

class DemoTugasService extends TugasService {
  final _data = <String, Map<String, Tugas>>{};
  int _nomor = 0;

  DemoTugasService() {
    auth.akun.addListener(_muat);
    _muat();
  }

  Map<String, Tugas> get _milikku =>
      _data.putIfAbsent(auth.akun.value?.uid ?? '', () => {});

  void _muat() => daftar.value = _milikku.values.toList()
    ..sort((a, b) => a.tenggat.compareTo(b.tenggat));

  @override
  void simpan(Tugas tugas) {
    final id = tugas.id.isEmpty ? '${++_nomor}' : tugas.id;
    _milikku[id] = tugas.salin(id: id);
    _muat();
  }

  @override
  void hapus(String id) {
    _milikku.remove(id);
    _muat();
  }
}

// Sprint 2: diganti Cloud Firestore.
final TugasService tugasService = DemoTugasService();
