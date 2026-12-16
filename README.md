# Kepasar

**Kepasar** adalah aplikasi mobile Flutter bertema **Platform promosi UMKM Jambi**. Kepasar menjadi wadah yang mempertemukan UMKM Jambi dengan pembeli: pengguna menjelajahi usaha lokal, melihat produk dan harganya, lalu memesan langsung lewat WhatsApp. Tidak ada keranjang atau checkout, sehingga transaksi dilakukan langsung antara pembeli dan penjual.

**Masalah yang diselesaikan:** UMKM di Jambi sulit dikenal karena promosinya tersebar di banyak grup dan media sosial, sehingga masyarakat sulit menemukan usaha yang dicari.

Proyek ini dibuat untuk **UAS Pemrograman Mobile (SIF65005)**, Program Studi Sistem Informasi, UIN Sulthan Thaha Saifuddin Jambi.

## Identitas

| | |
|---|---|
| Nama | Arsa Sindiana |
| NIM | 701240021 |
| Kelas | SI 5 |
| Dosen pengampu | Ahmad Nasukha, S.Hum., M.S.I |

## Fitur

- **Beranda** dengan hero, kolom pencarian, kategori, dan daftar UMKM pilihan.
- **Daftar UMKM** dengan pencarian (nama usaha, daerah, atau nama produk) dan filter kategori (Kuliner, Fashion, Kerajinan, Produk Lokal).
- **Detail UMKM**: foto, kategori, lokasi, deskripsi, daftar produk beserta harga, tombol **Pesan via WhatsApp**, dan tombol **Lihat di blog Kepasar**.
- **CRUD UMKM**: tambah (Daftar Jadi Mitra), lihat, ubah, dan hapus dengan dialog konfirmasi, memakai form yang tervalidasi.
- **CRUD produk** di dalam tiap UMKM: tambah, ubah, dan hapus produk dengan validasi dan konfirmasi hapus.
- **Pilih foto dari galeri** saat menambah atau mengubah UMKM.
- **Favorit**: simpan UMKM yang disukai.
- **Penyimpanan permanen** dengan SQLite, serta penanganan keadaan memuat, kosong, dan galat.

## Screenshot

| Beranda | Kategori dan UMKM Pilihan | Daftar UMKM |
|---|---|---|
| ![Beranda](screenshots/01-beranda.jpg) | ![Kategori](screenshots/02-kategori-pilihan.jpg) | ![Daftar](screenshots/03-daftar-umkm.jpg) |

| Detail UMKM | Produk dan harga | Form tambah |
|---|---|---|
| ![Detail](screenshots/04-detail-umkm.jpg) | ![Produk](screenshots/05-produk-umkm.jpg) | ![Form](screenshots/06-form-tambah.jpg) |

| Favorit |
|---|
| ![Favorit](screenshots/07-favorit.jpg) |

## Teknologi dan paket

- **Flutter** 3.x dan **Dart** 3.x (null safety, Material 3)
- **State management:** [provider](https://pub.dev/packages/provider)
- **Database:** [sqflite](https://pub.dev/packages/sqflite) (SQLite) dan [path](https://pub.dev/packages/path)
- **Buka WhatsApp dan blog:** [url_launcher](https://pub.dev/packages/url_launcher)
- **Foto dari galeri:** [image_picker](https://pub.dev/packages/image_picker) dan [path_provider](https://pub.dev/packages/path_provider)
- **Ikon aplikasi:** [flutter_launcher_icons](https://pub.dev/packages/flutter_launcher_icons)
- **Backend:** SQLite lokal di perangkat (dua tabel: `umkm` dan `produk`)

## Struktur folder

```
lib/
├── models/       # class Umkm dan Produk (toMap/fromMap)
├── services/     # database_service.dart (SQLite)
├── providers/    # umkm_provider.dart (state)
├── screens/      # halaman: beranda, daftar, detail, form, favorit
├── widgets/      # kartu UMKM, foto, tampilan kosong/galat
└── utils/        # konstanta dan fungsi format
```

## Cara menjalankan

1. Pasang [Flutter SDK](https://docs.flutter.dev/get-started/install) dan Android SDK.
2. Clone repositori ini:
   ```
   git clone https://github.com/arsasindiana/uas-mobile-701240021-kepasar.git
   cd uas-mobile-701240021-kepasar
   ```
3. Unduh dependensi:
   ```
   flutter pub get
   ```
4. Sambungkan HP Android (aktifkan Debugging USB) atau nyalakan emulator, lalu jalankan:
   ```
   flutter run
   ```
5. Cek kualitas kode dan tes:
   ```
   flutter analyze
   flutter test
   ```

Aplikasi tidak memerlukan konfigurasi API atau Firebase.

## Unduh dan tonton

- **APK release:** [Kepasar_701240021_v1.0.0.apk](https://github.com/arsasindiana/uas-mobile-701240021-kepasar/releases/download/v1.0.0/Kepasar_701240021_v1.0.0.apk)
- **Video penjelasan:** segera

## Sumber aset

- Logo Kepasar dan gambar kotak kategori: dokumentasi dan desain milik Kepasar.
- Data usaha, produk, dan harga: dari postingan di [blog Kepasar](https://kepasarjambiofficial.blogspot.com/).
- Foto produk: dokumentasi dan sumber internet yang dikumpulkan untuk blog Kepasar. Hak cipta tetap milik pemilik foto masing-masing, dan foto hanya dipakai untuk keperluan tugas kuliah.
- Paket: dari [pub.dev](https://pub.dev) seperti tercantum di bagian Teknologi dan paket.
