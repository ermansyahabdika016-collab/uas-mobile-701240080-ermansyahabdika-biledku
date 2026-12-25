import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/produk.dart';
import '../providers/produk_provider.dart';
import 'katalog_screen.dart';
import 'keranjang_screen.dart';

class DetailScreen extends StatelessWidget {
  final Produk produk;

  const DetailScreen({super.key, required this.produk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 60,
                child: Icon(Icons.lightbulb, size: 60),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              produk.nama,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Chip(label: Text(produk.kategori)),
            const SizedBox(height: 16),
            Text(
              formatRupiah(produk.harga),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text('Stok tersedia: ${produk.stok}'),
            const SizedBox(height: 16),
            const Text(
              'Deskripsi',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(produk.deskripsi),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: produk.stok == 0
                    ? null
                    : () {
                        context.read<ProdukProvider>().tambahKeKeranjang(produk);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Masuk keranjang')),
                        );
                      },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Tambah ke Keranjang'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const KeranjangScreen()),
                  );
                },
                child: const Text('Lihat Keranjang'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}