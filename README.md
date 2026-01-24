# perpus_app

Sistem Manajemen Perpustakaan dan Pelacak Membaca (Flutter)

## Ringkasan

`perpus_app` adalah aplikasi lintas-platform berbasis Flutter yang menyediakan
fitur pencarian buku (menggunakan Google Books public API), pengelolaan
pustaka lokal, pelacakan kemajuan membaca, dan statistik pengguna. Aplikasi
menggunakan GetX untuk manajemen state, `sqflite` untuk penyimpanan lokal,
dan `http` untuk komunikasi client-server.

## Fitur Utama

- Pencarian buku menggunakan Google Books API
- Menambahkan buku ke perpustakaan pribadi (wishlist, sedang dibaca, selesai)
- Melacak kemajuan membaca, catatan, dan cap waktu (timestamp)
- Penyimpanan lokal berbasis SQL (`sqflite`) dengan dukungan migrasi
- Autentikasi sederhana dan profil pengguna (lokal)
- Statistik: jumlah buku selesai, streak membaca, genre teratas, kecepatan rata-rata

## Arsitektur & Teknologi

- Bahasa: Dart & Flutter
- Manajemen state: GetX (`get` package)
- Penyimpanan lokal: `sqflite`, `path`, `get_storage`
- Jaringan: `http` (Google Books public API)
- Grafik/Chart: `fl_chart`

## Struktur Repo (ringkas)

- `lib/` — kode sumber aplikasi
  - `main.dart` — titik masuk aplikasi (inisialisasi `GetStorage`)
  - `app/data/services/api_service.dart` — panggilan ke API eksternal
  - `app/data/services/db_helper.dart` — database lokal dan operasi CRUD
  - `app/modules/` — modul fitur (controller, view)
- `android/`, `ios/`, `web/`, `linux/`, `macos/`, `windows/` — kode
  platform yang dihasilkan oleh Flutter

## File Penting

- [lib/app/data/services/api_service.dart](lib/app/data/services/api_service.dart)
- [lib/app/data/services/db_helper.dart](lib/app/data/services/db_helper.dart)
- [lib/main.dart](lib/main.dart)
- [pubspec.yaml](pubspec.yaml)

## Mulai Pengembangan (Development)

Prasyarat

- Flutter SDK (lihat https://docs.flutter.dev/get-started/install)
- Android Studio / Xcode atau VS Code dengan ekstensi Flutter

Pasang dependensi

```bash
flutter pub get
```

Jalankan (debug)

```bash
flutter run
```

Bangun rilis (Android)

```bash
flutter build apk --release
```

## Konfigurasi

- Google Books API: Aplikasi saat ini menggunakan endpoint publik tanpa
  kunci API. Untuk menggunakan kunci API, tambahkan ke `lib/app/data/services/api_service.dart`
  atau kelola melalui konfigurasi yang aman.

## Database & Migrasi Data

Database lokal diimplementasikan pada `DbHelper` menggunakan `sqflite`.
Helper ini menangani pembuatan tabel dan migrasi; berkas database saat ini
adalah `perpus.db` pada lokasi database platform. Operasi CRUD dan fungsi
statistik tersedia di `lib/app/data/services/db_helper.dart`.
