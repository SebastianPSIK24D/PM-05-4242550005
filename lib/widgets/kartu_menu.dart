import 'package:flutter/material.dart';

/// Mengubah 25000 menjadi "Rp25.000"
String formatRupiah(int nilai) {
  final String teks = nilai.toString();
  final StringBuffer hasil = StringBuffer();
  for (var i = 0; i < teks.length; i++) {
    // Titik pemisah setiap tiga digit dari kanan
    if (i > 0 && (teks.length - i) % 3 == 0) hasil.write('.');
    hasil.write(teks[i]);
  }
  return 'Rp$hasil';
}

/// Tampilan satu menu, stateless hanya menampilkan data yang diberikan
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
    final TextTheme teks = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nama, style: teks.titleMedium),
                  const SizedBox(height: 4),
                  Text(formatRupiah(harga), style: teks.bodyLarge),
                  const SizedBox(height: 8),
                  Chip(label: Text(kategori)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
