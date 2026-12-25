import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/produk_provider.dart';
import 'detail_screen.dart';
import 'form_produk_screen.dart';
import 'keranjang_screen.dart';

String formatRupiah(int harga) {
  final teks = harga.toString();
  final hasil = StringBuffer();
  for (var i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) hasil.write('.');
    hasil.write(teks[i]);
  }
  return 'Rp$hasil';
}

class KatalogScreen extends StatefulWidget {
  const KatalogScreen({super.key});

  @override
  State<KatalogScreen> createState() => _KatalogScreenState();
}

class _KatalogScreenState extends State<KatalogScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProdukProvider>().muatProduk();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProdukProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('BiledKu'),
        actions: [
          IconButton(
            icon: Badge(
              label: Text('${provider.totalItemKeranjang}'),
              isLabelVisible: provider.totalItemKeranjang > 0,
              child: const Icon(Icons.shopping_cart),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const KeranjangScreen()),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormProdukScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah Produk'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: provider.cari,
              decoration: const InputDecoration(
                hintText: 'Cari biled...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(child: _isiBody(provider)),
        ],
      ),
    );
  }

  Widget _isiBody(ProdukProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48),
            Text(provider.errorMessage!),
            ElevatedButton(
              onPressed: provider.muatProduk,
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      );
    }
    if (provider.daftarProduk.isEmpty) {
      return const Center(child: Text('Belum ada produk. Tambah produk dulu yo.'));
    }
    return ListView.builder(
      itemCount: provider.daftarProduk.length,
      itemBuilder: (context, index) {
        final produk = provider.daftarProduk[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.lightbulb)),
            title: Text(produk.nama),
            subtitle: Text('${produk.kategori} - Stok ${produk.stok}\n${formatRupiah(produk.harga)}'),
            isThreeLine: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(produk: produk)),
              );
            },
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FormProdukScreen(produk: produk)),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _konfirmasiHapus(context, produk.id!, produk.nama),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _konfirmasiHapus(BuildContext context, int id, String nama) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Produk'),
        content: Text('Yakin mau hapus $nama?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<ProdukProvider>().hapusProduk(id);
              Navigator.pop(dialogContext);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}