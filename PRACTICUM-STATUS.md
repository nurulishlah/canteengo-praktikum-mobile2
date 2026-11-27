# Status praktikum (27 November 2026)

> Pembaruan: kondisi dan hasil verifikasi terbaru ada di `LESSON_VERIFICATION.md`.
> Branch `praktikum-03` sampai `praktikum-07` kini ada. Branch 05–07
> mewarisi keterbatasan praktikum 4/5 yang dicatat di sana; bukan starter
> yang telah memenuhi seluruh latihan. Catatan di bawah bersifat historis.

Repository lokal ini **belum lengkap**. Sumber yang digunakan adalah sembilan file
`01-extracted.md`–`09-extracted.md` dan `README-ingestion.md` di
`/Users/muhamad/.hermes/profiles/elkatum/cache/scratch/canteengo-notion/`.
Direktori scratch dapat dihapus otomatis; simpan sumber secara terpisah jika diperlukan.
Tidak ada remote atau deployment.

## Peta starter yang diminta

Starter adalah keadaan **sebelum** praktikum, bukan hasil akhir praktikum tersebut.

| Branch | Cakupan yang diperlukan sebelum mulai | Status |
| --- | --- | --- |
| praktikum-01 | Belum ada proyek | Dibuat pada commit kosong awal |
| praktikum-02 | Hasil 01, dengan deviasi yang dicatat | Dibuat setelah latihan 01 |
| praktikum-03 | Hasil 01–02 | Belum dibuat |
| praktikum-04 | Hasil 01–03 | Belum dibuat |
| praktikum-05 | Hasil 01–04 | Belum dibuat |
| praktikum-06 | Hasil 01–05 | Belum dibuat |
| praktikum-07 | Hasil 01–06; mulai aplikasi GeoCamera terpisah | Belum dibuat |
| praktikum-08 | Hasil 01–07 termasuk GeoCamera | Belum dibuat |
| praktikum-09 | Hasil 01–08 termasuk animasi GeoCamera | Belum dibuat |

Rencana: pertahankan CanteenGo ketika membuat proyek GeoCamera terpisah untuk
07–09; jangan menimpa riwayat atau aplikasi CanteenGo. 02: navigasi adaptif,
grid dan aksesibilitas; 03: Riverpod dan cart; 04: Isar/cache; 05: Supabase;
06: arsitektur; 07: camera/lokasi; 08: animasi; 09: testing dan Android release.
02 dimulai tetapi belum lengkap; 03–09 belum diimplementasikan atau diverifikasi.

## Implementasi 01 yang tersedia

Flutter Android/web, ProviderScope, router Menu/Cart/Orders, tema Material,
placeholder menu, dan model MenuItem Freezed/JSON. Cart dan orders adalah
placeholder; tombol tambah belum berfungsi sebagaimana contoh. Splash yang
tercantum dalam tujuan tidak disertai implementasi pada langkah-langkah sumber.
Latihan menu tambahan, model OrderItem dan jumlah dummy di cart telah dikerjakan.
Belum digunakan lint very_good_analysis: analisis memakai flutter_lints. Test
hanya mencakup tampilan menu dan navigasi ke cart, bukan semua perilaku/rute.

## Perbedaan dari materi / integrasi aman

- Flutter 3.50.1 menghasilkan template dengan `material_ui`, yang bergantung pada
  `intl ^0.20.2` dan bertentangan dengan `intl ^0.19.0` dari materi; template
  tersebut tidak digunakan. Materi memakai `material.dart`, yang ditandai
  deprecated pada SDK ini; diagnostic deprecated_member_use disembunyikan,
  bukan berarti API sudah dimigrasi.
- Generator contoh Freezed 2 / analyzer 7 gagal dengan Dart 3.14 (visitor
  DotShorthandPropertyAccess); percobaan pertama timeout. Dipakai Freezed 4,
  freezed_annotation 3, build_runner 2.17 dan json_serializable 6.15; kelas
  Freezed menjadi abstract. `--delete-conflicting-outputs` sudah diabaikan oleh
  generator versi ini.
- Jangan memasukkan kunci Supabase/service role atau kredensial signing ke Git.
  Materi 05 menyarankan menonaktifkan RLS sementara: jangan lakukan pada
  produksi atau data nyata. Auth, database, realtime, storage dan RLS belum diuji.
- Materi 02/08 memerlukan pengujian text scaling, RTL, label semantics,
  keyboard dan reduced motion; semua belum diverifikasi di sini.

## Bukti pengujian

SDK `/Users/muhamad/Flutter/flutter-mobile2-stable/bin/flutter` 3.50.1,
Dart 3.14.0. Pada implementasi parsial 01 di `main`:

- `flutter pub get`: berhasil setelah upgrade dependensi generator.
- `dart run build_runner build --delete-conflicting-outputs`: berhasil setelah
  upgrade; opsi tersebut diperingatkan tidak lagi digunakan. Peringatan awal
  tentang constraint json_annotation diperbaiki setelahnya.
- `flutter test`: 1 widget test lulus.
- `flutter analyze`: tidak ada issue dengan suppression yang dijelaskan di atas.
- `flutter build web`: berhasil (`build/web`); tidak diuji di browser.
- `flutter build apk --debug`: timeout 240 detik pada Gradle assembleDebug;
  tidak ada klaim APK berhasil.
- Test awal sebelum implementasi gagal kompilasi karena CanteenGoApp belum ada.
  Tidak ada verifikasi device, integrasi backend, release signing, AAB, atau
  pengujian per branch; branch 01 kosong sehingga tidak dapat dianalisis.

Gunakan path SDK di atas atau tambahkan bin ke PATH sebelum mengulang perintah.

Pada penyelesaian latihan 01: build_runner berhasil, flutter test 3 tes lulus, dan flutter analyze tanpa issue. Dummy count bukan state nyata. Splash tidak diimplementasikan karena tidak ada langkah spesifik dalam sumber. Lint tetap flutter_lints, bukan very_good_analysis.

## Progres parsial 02

ShellRoute mempertahankan navigasi bottom bar pada lebar <600 dan rail pada lebar lebih besar, serta grid menu 2/3/4 kolom. Navigasi memilih rute aktual; grid tidak menyembunyikan menu pertama di balik skeleton contoh sumber. Tes widget memeriksa navigasi responsif dan dua breakpoint grid. Belum ada tokens/breakpoints terpisah, skeleton, empty/error state, pengujian RTL, keyboard, text scaling atau reduced motion; grid pada layar sempit dan skala teks besar belum diverifikasi. Tombol tambah masih placeholder. Jangan membuat praktikum-03 sampai cakupan 02 selesai.

Pada progres 02, `flutter test` lulus 5 tes dan `flutter analyze` tidak menemukan issue. Tidak ada pengujian device atau browser.
