import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/produk_provider.dart';
import 'katalog_screen.dart';

class KeranjangScreen extends StatelessWidget {
  const KeranjangScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProdukProvider>();
    final produkDiKeranjang = provider.daftarProduk
        .where((p) => provider.jumlahDiKeranjang(p) > 0)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: produkDiKeranjang.isEmpty
          ? const Center(child: Text('Keranjang masih kosong'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: produkDiKeranjang.length,
                    itemBuilder: (context, index) {
                      final produk = produkDiKeranjang[index];
                      final jumlah = provider.jumlahDiKeranjang(produk);
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        child: ListTile(
                          title: Text(produk.nama),
                          subtitle: Text('${formatRupiah(produk.harga)} x $jumlah'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () => provider.kurangiKeranjang(produk),
                              ),
                              Text('$jumlah'),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () => provider.tambahKeKeranjang(produk),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          Text(
                            formatRupiah(provider.totalHargaKeranjang),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            provider.kosongkanKeranjang();
                            showDialog(
                              context: context,
                              builder: (dialogContext) => AlertDialog(
                                title: const Text('Checkout Berhasil'),
                                content: const Text('Terima kasih sudah belanja di BiledKu.'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                      Navigator.pop(context);
                                    },
                                    child: const Text('Oke'),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: const Text('Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}