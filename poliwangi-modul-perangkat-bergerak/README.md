# Poliwangi Modul Perangkat Bergerak

Project praktikum Flutter yang berisi beberapa modul.

## Persiapan
1. Pastikan Flutter SDK dan Android Studio/VS Code sudah terpasang.
2. Buka folder project ini di VS Code.
3. Jalankan perintah berikut dari terminal pada folder yang berisi `pubspec.yaml`:

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter run
```

`flutter pub get` diperlukan untuk mengambil dependency modul, termasuk Riverpod dan GoRouter.

## Modul di folder `lib`
- `modul_02`: Dashboard akademik responsif.
- `modul_03`: Pengelolaan KRS menggunakan Riverpod dan GoRouter.
- `modul_04`: Daftar pengumuman dengan Future dan REST API.
- `modul_05`: Daftar tugas dengan penyimpanan lokal SharedPreferences.
- `modul_06`: Pemilihan foto, berkas, dan lokasi perangkat.
- `modul7`: Model data tugas.

Aplikasi yang dijalankan dari `main.dart` saat ini membuka Modul 05.
Untuk menjalankan modul lain, ubah import dan widget pada `lib/main.dart` ke app modul yang ingin diuji.
