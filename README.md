# pm-tugas-05-4241250014
Tugas Rutin 5: Halaman Menu UMKM Kuliner Medan (Flutter) oleh Qatrunnada Athirah Herdiyanto (4241250014), kelas PSIK 24C.

Aplikasi satu halaman untuk UMKM fiktif **Warung Sarapan Kak Nia**: identitas usaha, kontak, dan 5 menu yang bisa ditandai favorit.

## Cara menjalankan
```bash
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
```

## Tangkapan layar
| Mode terang | Mode gelap |
|-------------|------------|
| ![terang] (screenshot/screenshot_terang.png) | ![gelap] (screenshot/screenshot_gelap.png) |

## Diagram widget tree
`[S]` = StatelessWidget, `[F]` = StatefulWidget.

```mermaid
graph TD
    A["MenuUmkmApp [S]"] --> B["MaterialApp (theme + darkTheme)"]
    B --> C["HalamanMenu [S]"]
    C --> D["Scaffold"]
    D --> E["AppBar"]
    D --> F["SingleChildScrollView > Column"]
    F --> G["KepalaUsaha [S]: Image, Text"]
    F --> H["KartuKontak [S]: Card > ListTile x3"]
    F --> I["FilledButton + OutlinedButton"]
    F --> J["KartuMenu [S] x5: Card > ListTile > Chip"]
    J --> K["TombolFavorit [F]: IconButton"]
```

## Penjelasan arsitektur dan pemilihan Stateless/Stateful
Widget tree adalah susunan widget yang saya tulis di fungsi build(). Isinya hanya konfigurasi yang bersifat immutable, sehingga dibuat ulang setiap kali build() dipanggil. Element tree adalah pasangan dari widget tree yang bertahan lama. Setiap widget punya satu Element yang menyimpan objek State dan berfungsi sebagai BuildContext. Saat setState() dipanggil, Element ditandai kotor, build() dijalankan lagi, lalu Flutter membandingkan widget baru dengan yang lama. Bila tipe dan key-nya sama, Element dan RenderObject lama dipakai ulang. Render tree berisi RenderObject yang menghitung ukuran dan posisi (layout) lalu menggambar ke layar.

Pada aplikasi ini, MenuUmkmApp, HalamanMenu, KepalaUsaha, KartuKontak, dan KartuMenu saya buat Stateless karena tampilannya hanya bergantung pada parameter dari luar dan tidak ada data yang berubah akibat interaksi pengguna. Hanya TombolFavorit yang Stateful, karena status favorit (_favorit) berubah ketika ditekan dan harus bertahan selama halaman hidup. Saya membuatnya sekecil mungkin agar setState hanya membangun ulang satu tombol, bukan seluruh halaman, dan masing-masing menu memiliki status favoritnya sendiri. Konstruktor const dipakai pada widget yang tidak berubah supaya Flutter dapat melewati pembangunan ulangnya.

## Pemenuhan spesifikasi
1. `MaterialApp` memakai `ColorScheme.fromSeed` dan `darkTheme`. Satu-satunya warna yang ditulis langsung adalah seed color; warna lain dibaca lewat `Theme.of(context).colorScheme`.
2. Kepala berisi gambar aset, nama usaha, dan deskripsi; kontak memakai `Card` + `ListTile` (3 baris).
3. 5 menu ditampilkan oleh `KartuMenu` (Stateless) dengan parameter `nama`, `harga`, `kategori` (ditampilkan sebagai `Chip`).
4. `TombolFavorit` (Stateful kecil) mengganti ikon hati dan menampilkan `SnackBar`.
5. Komponen Material 3: `Card`, `ListTile`, `Chip`, `FilledButton`, `OutlinedButton`, `IconButton`, `AppBar`, `SnackBar`.
6. Widget test di `test/widget_test.dart` memeriksa perubahan ikon favorit setelah ditekan.

## Kendala & Solusi
1. **Kendala:** Perintah `flutter run -d chrome`, `flutter analyze`, dan `flutter test` gagal dengan pesan `Unhandled exception: Error on line 62, column 3: Duplicate mapping key`, sehingga tidak ada halaman yang tampil. Penyebabnya adalah `pubspec.yaml` memiliki dua baris `uses-material-design: true` di dalam blok `flutter:` (satu bawaan template dan satu lagi tertambah saat mendaftarkan aset).
   **Solusi:** Menghapus salah satu baris yang terduplikasi, memastikan `assets:` sejajar dengan `uses-material-design:` dengan indentasi 2 spasi, lalu menjalankan `flutter pub get` dan `flutter run -d chrome` kembali.
2. **Kendala:** Gambar header tampak terpotong di bagian atas dan bawah ketika aplikasi dibuka di Chrome yang layarnya lebar.
   **Solusi:** Menyadari bahwa penyebabnya adalah `fit: BoxFit.cover` dengan tinggi tetap 180, sehingga gambar dipotong mengikuti lebar layar. Tampilan tetap dipertahankan karena tidak mengganggu fungsi aplikasi.

## Pernyataan Penggunaan AI
Saya menggunakan Claude untuk membantu menyusun kode, widget test. Saya sudah menjalankan, menguji, dan memahami kode serta penjelasan tersebut.