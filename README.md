# Bahasaku – Belajar Bahasa Daerah Jambi

Aplikasi pembelajaran kosakata Bahasa Jambi menggunakan Flutter dan Dart.

## Fitur
- Beranda aplikasi
- Materi kosakata
- Kamus dan pencarian
- Tambah, lihat, ubah, hapus kosakata (CRUD)
- Validasi form
- Kuis pilihan ganda dan skor
- Profil aplikasi
- Penyimpanan SQLite
- State management Provider

## Teknologi
- Flutter 3.x
- Dart 3.x
- Material 3
- Provider
- sqflite
- path

## Cara menjalankan
1. Install Flutter SDK dan Android Studio/VS Code.
2. Ekstrak folder proyek.
3. Buka folder `bahasaku` di VS Code.
4. Jalankan `flutter doctor`.
5. Jalankan `flutter pub get`.
6. Hubungkan HP Android dengan USB debugging atau buka emulator.
7. Jalankan `flutter run`.

## Struktur
- `lib/models`: model data
- `lib/providers`: state management
- `lib/services`: database SQLite
- `lib/screens`: halaman aplikasi
- `lib/widgets`: komponen tampilan

## Catatan data
Kosakata awal adalah contoh pembelajaran. Bahasa Jambi memiliki variasi lokal; periksa kembali arti dan contoh kalimat dengan penutur setempat sebelum publikasi.

## Pengujian
Jalankan `flutter analyze` dan `flutter test`.
## 📱 Tampilan Aplikasi

### Halaman Beranda
![Beranda](screenshots/beranda.png)

### Halaman Materi
![Materi](screenshots/materi.png)

### Halaman Kamus
![Kamus](screenshots/kamus.png)

### Halaman Tambah Kosakata
![Tambah Kosakata](screenshots/tambah_kosakata.png)

### Halaman Kuis
![Kuis](screenshots/kuis.png)

### Halaman Profil
![Profil](screenshots/profil.png)