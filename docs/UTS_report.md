# Laporan UAS — perpus_app

Nama:
NIM:
Mata Kuliah:
Dosen Pengampu:
Tanggal:

## Ringkasan

Tuliskan ringkasan singkat aplikasi (maks. 150 kata): tujuan, fungsi utama, dan teknologi inti.

## Daftar Isi

1. Ringkasan
2. Deskripsi Aplikasi
3. Fitur
4. Arsitektur & Teknologi
5. Implementasi Client-Server
6. Database Lokal
7. Alur Data & CRUD
8. Instruksi Menjalankan Aplikasi
9. Screenshot
10. Link Video Demo
11. Catatan Konfigurasi
12. Daftar File Penting
13. Kesimpulan

## 2. Deskripsi Aplikasi

Jelaskan tujuan aplikasi, target pengguna, dan cakupan fungsionalitas (mis. mencari buku, menambah ke perpustakaan, melacak kemajuan membaca, statistik).

## 3. Fitur

- Pencarian buku via Google Books API
- Menambahkan buku ke perpustakaan pribadi (status: wishlist/reading/completed)
- Melacak progress membaca dan catatan
- Statistik pengguna (jumlah selesai, streak, genre teratas, kecepatan membaca rata-rata)
- Autentikasi sederhana dan profil pengguna (lokal)

## 4. Arsitektur & Teknologi

- Bahasa: Dart + Flutter
- State management: GetX (`get`)
- Jaringan: `http`
- Penyimpanan lokal: `sqflite`, `path`, `get_storage`
- Grafik: `fl_chart`
- Struktur modul mengikuti pattern modul (controller, view, models, services)

## 5. Implementasi Client-Server

- Endpoint/publik API yang digunakan: Google Books API
- File utama implementasi: `lib/app/data/services/api_service.dart`
- Ringkasan alur panggilan: tampilan -> controller -> `ApiService` -> HTTP GET -> parse JSON -> tampilkan data

## 6. Database Lokal

- Library: `sqflite`
- File helper: `lib/app/data/services/db_helper.dart`
- Nama database: `perpus.db` (tersimpan di path database platform)
- Tabel utama: `users`, `library` (lihat struktur kolom di `db_helper.dart`)
- Migrasi: handler onUpgrade di `DbHelper` menangani peningkatan versi dan penambahan kolom

## 7. Alur Data & CRUD

- Tambah user: `insertUser` (di `DbHelper`)
- Login: `login` (query pada tabel `users`)
- Tambah buku ke library: `addToLibrary(LibraryBook book)`
- Ambil daftar library: `getLibraryBooks(userId)`
- Perbarui buku: `updateLibraryBook(LibraryBook book)` / `updateReadingProgress(...)`
- Hapus buku: `removeFromLibrary(id)`

Cantumkan potongan kode penting jika diperlukan (opsional).

## 8. Instruksi Menjalankan Aplikasi

Prasyarat:

- Flutter SDK terinstal
- Perangkat/emulator tersedia

Install dependensi:

```bash
flutter pub get
```

Menjalankan (debug):

```bash
flutter run
```

Membangun APK (release):

```bash
flutter build apk --release
```

## 9. Screenshot

Masukkan screenshot ke folder `docs/screenshots/` dengan nama dan deskripsi:

- `01_login.png` — layar login
- `02_home.png` — layar beranda / pencarian buku
- `03_book_detail.png` — detail buku
- `04_library.png` — daftar perpustakaan pribadi
- `05_statistics.png` — layar statistik

Cantumkan keterangan singkat di bawah setiap screenshot.

## 10. Link Video Demo

Sertakan tautan ke video demo (YouTube atau Drive). Contoh format:

- Video demo: https://youtu.be/your_demo_link

## 11. Catatan Konfigurasi

- Jika menggunakan API key: jangan commit kunci API ke repo publik.
- Lokasi konfigurasi API: `lib/app/data/services/api_service.dart`
- Jika perlu menambah file `.env` atau mechanism secure store, jelaskan langkahnya.

## 12. Daftar File Penting

- `pubspec.yaml` — daftar dependensi
- `lib/main.dart` — entry point aplikasi
- `lib/app/data/services/api_service.dart` — panggilan ke Google Books API
- `lib/app/data/services/db_helper.dart` — manajemen database lokal
- `lib/app/modules/` — modul fitur (controllers, views, models)

## 13. Kesimpulan

Ringkasan pencapaian, batasan saat ini (mis. belum ada integrasi server-side remote untuk user auth), dan saran pengembangan lanjutan.

---

Instruksi pengumpulan:

- Masukkan berkas `UTS_report.md` ini ke `docs/UTS_report.md` atau ekpor ke PDF sebagai `docs/UTS_report.pdf`.
- Pastikan `docs/screenshots/` terisi screenshot yang diminta.
- Cantumkan tautan video demo di bagian 10.
