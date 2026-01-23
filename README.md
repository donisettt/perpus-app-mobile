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

## Pengujian

Repositori ini belum berisi pengujian otomatis. Untuk menambahkan dan menjalankan
pengujian Flutter, tambahkan berkas tes di folder `test/` lalu jalankan:

```bash
flutter test
```

## Screenshot, Demo & Pengumpulan UAS

Untuk pengumpulan UAS disarankan menambahkan pada folder `docs/`:

- `UTS_report.pdf` — laporan singkat yang menjelaskan aplikasi, arsitektur,
  screenshot, dan tautan demo
- `screenshots/` — screenshot penting (login, pencarian, perpustakaan, detail)
- Tautan video demo (YouTube/Drive) yang dicantumkan di dalam PDF

## Rekomendasi Penyelesaian

- Tambahkan `docs/UTS_report.pdf` berisi screenshot dan tautan video demo
- Cantumkan catatan konfigurasi atau cara menambahkan kunci API (jangan
  commit kunci sensitif ke repo)
- Tambahkan pengujian unit/widget untuk alur penting (login, tambah buku,
  update progress)

## Cara Berkontribusi

1. Fork repositori
2. Buat branch fitur: `git checkout -b feat/your-feature`
3. Commit dan push: `git push origin feat/your-feature`
4. Buka pull request dengan deskripsi perubahan

## Lisensi

Cantumkan lisensi proyek di sini (mis. MIT, Apache-2.0) atau hapus bagian ini
jika proyek bersifat proprietary.

## Kontak

Untuk pertanyaan mengenai kode sumber, buka issue di repository atau hubungi
pengelola proyek.
