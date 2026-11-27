# canteengo

Dua aplikasi Flutter: CanteenGo di root dan GeoCamera di `geocamera/`.
Peta starter `praktikum-07`–`praktikum-09`, cara menjalankan, keterbatasan
prasyarat dan hasil verifikasi ada di [GEO-STAGES.md](GEO-STAGES.md).

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Sumber menu Supabase (praktikum 5)

Tanpa konfigurasi aplikasi menggunakan data contoh. Untuk memakai backend uji,
jalankan dengan `--dart-define=SUPABASE_URL=...` dan
`--dart-define=SUPABASE_ANON_KEY=...` (keduanya wajib bersamaan). Anon key
adalah konfigurasi publik, bukan rahasia; jangan gunakan service-role key.
Contoh tabel dan kebijakan read-only ada di `supabase/menu.sql`; tinjau izin
dan RLS sesuai proyek sebelum menjalankannya. Native menggunakan cache Isar;
web hanya cache memori yang hilang saat reload. Lihat `LESSON_VERIFICATION.md`
untuk keterbatasan dan bukti pengujian.


## Status filter dan sinkronisasi

Chip kategori saat ini memfilter daftar di memori. Query kategori Isar dan
Supabase tersedia untuk latihan tetapi belum terhubung ke chip; jangan anggap
filter server sudah aktif. Tanggal di layar adalah waktu revalidasi berhasil
pada sesi aplikasi saat ini, bukan timestamp persisten atau bukti sinkronisasi
server. Rincian, urutan starter, dan batas pengujian ada di
`LESSON_VERIFICATION.md`.
