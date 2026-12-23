import 'package:beresin/models/tugas.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tugas = Tugas(
    judul: 'Laporan Mobile',
    kategori: 'Kuliah',
    tenggat: DateTime(2026, 12, 23, 8),
  );

  test('tugas baru belum selesai', () {
    expect(tugas.selesai, false);
  });

  test('data tidak berubah setelah disimpan dan dibaca', () {
    final hasil = Tugas.dariMap('1', tugas.keMap());
    expect(hasil.judul, tugas.judul);
    expect(hasil.tenggat, tugas.tenggat);
  });

  test('format tenggat hari ini', () {
    expect(formatTenggat(tugas.tenggat, sekarang: DateTime(2026, 12, 23)),
        'Hari ini, 08.00');
  });
}
