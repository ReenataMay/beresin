# Beresin
Manajer tugas kuliah (Flutter, Material 3). Capstone Pemrograman Mobile INF23531.

## Fitur
- Daftar, login, logout
- Beranda: progres dan tenggat terdekat
- Tambah, lihat, ubah, hapus tugas; tandai selesai
- Kategori dan filter status
- Validasi form

## Menjalankan
Pakai Flutter stable terbaru.

    flutter create --platforms=android --project-name beresin .
    flutter pub get
    flutter run

Sprint 1: data masih disimpan di memori (akun contoh `demo@beresin.id` / `123456`).
Firebase Authentication dan Cloud Firestore dikerjakan pada Sprint 2.

## Pengujian dan rilis
    flutter test
    flutter build apk --release

## Struktur
    lib/
      main.dart
      models/  services/  pages/  widgets/  theme/
    test/
    docs/      proposal, wireframe, dan desain UI

## Pembagian tugas
| Anggota | Bagian |
|---|---|
| Renata | Repo, login, daftar, profil, autentikasi |
| Dwiky | Model tugas, form, CRUD |
| Nabil | Tema, komponen |
| Nadya | Beranda, daftar tugas, navigasi |
| Rehan | Pengujian, README |
