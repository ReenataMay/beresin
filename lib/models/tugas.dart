const daftarKategori = ['Kuliah', 'Organisasi', 'Pribadi'];

class Tugas {
  final String id, judul, kategori, catatan;
  final DateTime tenggat;
  final bool selesai;

  const Tugas({
    this.id = '',
    required this.judul,
    required this.kategori,
    required this.tenggat,
    this.catatan = '',
    this.selesai = false,
  });

  Tugas salin({String? id, bool? selesai}) => Tugas(
        id: id ?? this.id,
        judul: judul,
        kategori: kategori,
        tenggat: tenggat,
        catatan: catatan,
        selesai: selesai ?? this.selesai,
      );

  Map<String, dynamic> keMap() => {
        'judul': judul,
        'kategori': kategori,
        'tenggat': tenggat.millisecondsSinceEpoch,
        'catatan': catatan,
        'selesai': selesai,
      };

  factory Tugas.dariMap(String id, Map<String, dynamic> m) => Tugas(
        id: id,
        judul: m['judul'] as String? ?? '',
        kategori: m['kategori'] as String? ?? daftarKategori.first,
        tenggat: DateTime.fromMillisecondsSinceEpoch(m['tenggat'] as int? ?? 0),
        catatan: m['catatan'] as String? ?? '',
        selesai: m['selesai'] as bool? ?? false,
      );
}

/// Contoh: "Hari ini, 08.00", "Besok, 19.00", "30 Des 2026, 10.00".
String formatTenggat(DateTime t, {DateTime? sekarang}) {
  const bulan = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', //
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
  ];
  final n = sekarang ?? DateTime.now();
  final selisih = DateTime.utc(t.year, t.month, t.day)
      .difference(DateTime.utc(n.year, n.month, n.day))
      .inDays;
  String dua(int x) => x.toString().padLeft(2, '0');
  final hari = switch (selisih) {
    0 => 'Hari ini',
    1 => 'Besok',
    _ => '${t.day} ${bulan[t.month - 1]} ${t.year}',
  };
  return '$hari, ${dua(t.hour)}.${dua(t.minute)}';
}
