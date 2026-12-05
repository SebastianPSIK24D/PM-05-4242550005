import 'package:flutter/material.dart';

const Color warnaBenih = Color(0xFF6F4E37);

void main() => runApp(const KedaiApp());

/// Widget akar tema terang dan gelap. Stateless karena tema tetap.
class KedaiApp extends StatelessWidget {
  const KedaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kedai Kopi Sebastian',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: warnaBenih),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: warnaBenih,
          brightness: Brightness.dark,
        ),
      ),
      home: const HalamanKedai(),
    );
  }
}

/// Halaman utama
class HalamanKedai extends StatelessWidget {
  const HalamanKedai({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kedai Kopi Sebastian')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _KepalaUsaha(),
          SizedBox(height: 16),
          _TombolAksi(),
          SizedBox(height: 16),
          _KartuKontak(),
        ],
      ),
    );
  }
}

/// Gambar, nama usaha, dan deskripsi singkat.
class _KepalaUsaha extends StatelessWidget {
  const _KepalaUsaha();

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/images/kedai.jpg',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            // Cadangan jika gambar gagal dimuat.
            errorBuilder: (context, error, stackTrace) => ColoredBox(
              color: skema.primaryContainer,
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: Icon(
                  Icons.local_cafe,
                  size: 64,
                  color: skema.onPrimaryContainer,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Kedai Kopi Sebastian', style: teks.headlineSmall),
        const SizedBox(height: 4),
        Text(
          'Kopi khas Sumatera Utara dan jajanan Medan, disajikan hangat '
          'sejak pagi.',
          style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// Dua tombol aksi; keduanya hanya menampilkan SnackBar sebagai simulasi
class _TombolAksi extends StatelessWidget {
  const _TombolAksi();

  void _beritahu(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () => _beritahu(context, 'Pesanan dikirim (simulasi)'),
            icon: const Icon(Icons.shopping_bag_outlined),
            label: const Text('Pesan'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _beritahu(context, 'Tautan disalin (simulasi)'),
            icon: const Icon(Icons.share_outlined),
            label: const Text('Bagikan'),
          ),
        ),
      ],
    );
  }
}

/// Informasi kontak dalam satu Card
class _KartuKontak extends StatelessWidget {
  const _KartuKontak();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text('Jl. Gatot Subroto No. 10, Medan'),
            subtitle: Text('Alamat'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.phone_outlined),
            title: Text('0812-3456-7890'),
            subtitle: Text('Telepon / WhatsApp'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.schedule),
            title: Text('08.00 - 22.00 WIB'),
            subtitle: Text('Jam buka'),
          ),
        ],
      ),
    );
  }
}
