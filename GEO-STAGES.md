# Peta starter GeoCamera dan verifikasi

Dua proyek Flutter terpisah: CanteenGo di root, GeoCamera di `geocamera/`.
Branch adalah titik **sebelum** pelajaran; `main` berisi hasil pelajaran 9.

| Ref | Commit integrasi | Snapshot sumber GeoCamera | Isi |
| --- | --- | --- | --- |
| `praktikum-07` | `8c36797` | `6521dc2` | Template awal counter, sebelum camera/GPS |
| `praktikum-08` | `0dc316f` | `4c0c67d6d5bd2d133230964f180f187090b2995b` | Hasil 7, camera dan GPS |
| `praktikum-09` | `e86d2bf` | `fb67f742fe339e011d723124d04464e614156109` | Hasil 8, animasi dan preview |
| `main` | `2253330` dan commit dokumentasi berikutnya | `26a425bbf86009206e1e87b65026132547d58f91` | Hasil 9, tes dan persiapan release |

Setiap tree `geocamera/` identik dengan tree commit sumber yang disebut; sumber
memiliki sejarah bercabang, jadi snapshot disalin, bukan cherry-pick. Commit
integrasi berurutan sebagai turunan `46b8f77` dan mempertahankan seluruh riwayat
CanteenGo. `praktikum-07` dipindahkan dari `cbdfa37` (yang tetap menjadi leluhur)
ke baseline GeoCamera setelah follow-up CanteenGo. Branch 01–06 tidak dipindahkan.

```sh
git switch praktikum-07       # ganti ke 08 atau 09 sesuai pelajaran
cd geocamera
flutter pub get
flutter analyze
flutter test
flutter run                   # device Android/iOS yang sesuai
```

Untuk CanteenGo jalankan perintah dari root, bukan `geocamera/`. Simpan pekerjaan
sebelum berpindah branch. `git log --graph --oneline --all --decorate` menunjukkan
seluruh ancestry. Tidak ada push atau remote baru.

## Keterbatasan prasyarat

Starter 07–09 mewarisi follow-up CanteenGo, tetapi bukan klaim semua latihan 4–6
selesai. Praktikum 4: cache web hanya memori (bukan IndexedDB), timestamp
revalidasi hanya sesi berjalan, migrasi dan persistensi device belum diverifikasi.
Praktikum 5: query kategori backend/Isar belum tersambung ke UI; backend live,
RLS dan integrasi belum diverifikasi. Praktikum 6: DTO dan refresh use case ada,
tetapi bukan Clean Architecture dengan dependency inversion penuh. Detail dan
riwayat hasil sebelumnya: `LESSON_VERIFICATION.md`.

## Verifikasi lokal 27 November 2026

Dengan Flutter 3.50.1 / Dart 3.14.0, `flutter pub get`, `flutter analyze`, dan
`flutter test` berhasil pada tiap snapshot GeoCamera: starter 07 satu tes;
starter 08 tiga tes; starter 09 tiga tes; hasil akhir tiga tes. Analyzer tidak
menemukan issue. Root CanteenGo pada `main`: analyze bersih, 23 tes lulus.
Versi Flutter lain pada PATH memakai Dart 3.12 dan tidak memenuhi constraint
proyek; gunakan SDK yang sesuai, misalnya
`/Users/muhamad/Flutter/flutter-mobile2-stable/bin/flutter` pada mesin ini.

Tes widget menggunakan pengganti plugin dan tidak membuktikan interaksi device.
Tidak ada verifikasi baru untuk kamera/GPS fisik, permission, animasi di device,
iOS build, browser, signing atau distribusi. `geocamera/README.md` menjelaskan
release dan deviasi, termasuk bundle tanpa kunci bersifat unsigned serta fitur
opsional yang belum dibuat. Jangan commit key atau file build.
