import 'package:material_ui/material_ui.dart';

/// Data menu (fiktif). const: tidak berubah selama aplikasi berjalan.
const List<({String nama, int harga, String kategori})> daftarMenu = [
  (nama: 'Lontong Medan', harga: 18000, kategori: 'Makanan'),
  (nama: 'Mie Gomak', harga: 22000, kategori: 'Makanan'),
  (nama: 'Bika Ambon', harga: 25000, kategori: 'Kue'),
  (nama: 'Bolu Meranti', harga: 30000, kategori: 'Kue'),
  (nama: 'Teh Telur Medan', harga: 15000, kategori: 'Minuman'),
];

/// Mengubah 18000 menjadi "Rp18.000".
String formatRupiah(int angka) {
  final teks = angka.toString();
  final hasil = StringBuffer();
  for (var i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) hasil.write('.');
    hasil.write(teks[i]);
  }
  return 'Rp$hasil';
}

void main() => runApp(const MenuUmkmApp());

/// Akar aplikasi. Stateless: hanya menyusun tema, tidak punya data yang berubah.
class MenuUmkmApp extends StatelessWidget {
  const MenuUmkmApp({super.key});

  // Satu-satunya warna yang ditulis langsung: seed color tema.
  static const Color _seed = Color(0xFFC2571A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu UMKM Kuliner Medan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seed),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seed,
          brightness: Brightness.dark,
        ),
      ),
      // themeMode bawaan = ThemeMode.system (mengikuti pengaturan perangkat).
      home: const HalamanMenu(),
    );
  }
}

/// Halaman utama. Stateless: semua datanya tetap; bagian yang berubah
/// dipisah ke TombolFavorit.
class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  void _tampilkanPesan(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Warung Sarapan Kak Nia')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const KepalaUsaha(),
            const SizedBox(height: 16),
            const KartuKontak(),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => _tampilkanPesan(
                    context,
                    'Pesanan dikirim lewat WhatsApp (simulasi)',
                  ),
                  icon: const Icon(Icons.chat_outlined),
                  label: const Text('Pesan'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _tampilkanPesan(
                    context,
                    'Membuka peta lokasi (simulasi)',
                  ),
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Lihat lokasi'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Daftar Menu', style: teks.titleLarge),
            const SizedBox(height: 8),
            for (final menu in daftarMenu)
              KartuMenu(
                nama: menu.nama,
                harga: menu.harga,
                kategori: menu.kategori,
              ),
          ],
        ),
      ),
    );
  }
}

/// Kepala halaman: gambar, nama usaha, deskripsi. Stateless.
class KepalaUsaha extends StatelessWidget {
  const KepalaUsaha({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/images/header.png',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            // Cadangan bila aset belum terdaftar di pubspec.yaml.
            errorBuilder: (context, error, stackTrace) => Container(
              height: 180,
              width: double.infinity,
              color: skema.primaryContainer,
              alignment: Alignment.center,
              child: const Icon(Icons.restaurant, size: 64),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text('Warung Sarapan Kak Nia', style: teks.headlineSmall),
        const SizedBox(height: 4),
        Text(
          'Sarapan dan jajanan khas Medan sejak 2015: lontong, mie gomak, '
          'dan kue tradisional yang dibuat segar setiap pagi.',
          style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// Informasi kontak: Card + ListTile (3 baris). Stateless.
class KartuKontak extends StatelessWidget {
  const KartuKontak({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.phone_outlined),
            title: Text('+62 812-0000-0000'),
            subtitle: Text('WhatsApp / telepon'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text('Jl. Contoh No. 1, Medan'),
            subtitle: Text('Sumatera Utara'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.schedule_outlined),
            title: Text('06.00 - 14.00 WIB'),
            subtitle: Text('Setiap hari'),
          ),
        ],
      ),
    );
  }
}

/// Satu menu. Stateless: tampilannya hanya bergantung pada parameter.
class KartuMenu extends StatelessWidget {
  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  final String nama;
  final int harga;
  final String kategori;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(nama),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(formatRupiah(harga)),
            const SizedBox(height: 4),
            Wrap(children: [Chip(label: Text(kategori))]),
          ],
        ),
        trailing: TombolFavorit(namaMenu: nama),
      ),
    );
  }
}

/// Tombol favorit. Stateful kecil: hanya bagian ini yang menyimpan data berubah.
class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key, required this.namaMenu});

  final String namaMenu;

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false; // state: bertahan di objek State saat rebuild

  void _ubah() {
    setState(() => _favorit = !_favorit);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _favorit
                ? '${widget.namaMenu} ditambahkan ke favorit'
                : '${widget.namaMenu} dihapus dari favorit',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _ubah,
      tooltip: _favorit ? 'Hapus dari favorit' : 'Tandai favorit',
      icon: Icon(
        _favorit ? Icons.favorite : Icons.favorite_border,
        color: _favorit ? Theme.of(context).colorScheme.error : null,
      ),
    );
  }
}