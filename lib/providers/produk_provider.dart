import 'package:flutter/material.dart';
import '../models/produk.dart';
import '../services/database_service.dart';

class ProdukProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();

  List<Produk> _semuaProduk = [];
  bool isLoading = false;
  String? errorMessage;
  String kataKunci = '';

  final Map<int, int> _keranjang = {};

  List<Produk> get daftarProduk {
    if (kataKunci.isEmpty) return _semuaProduk;
    return _semuaProduk
        .where((p) => p.nama.toLowerCase().contains(kataKunci.toLowerCase()))
        .toList();
  }

  Map<int, int> get keranjang => _keranjang;

  int get totalItemKeranjang =>
      _keranjang.values.fold(0, (total, jumlah) => total + jumlah);

  int get totalHargaKeranjang {
    var total = 0;
    for (final entry in _keranjang.entries) {
      final produk = _semuaProduk.where((p) => p.id == entry.key).firstOrNull;
      if (produk != null) total += produk.harga * entry.value;
    }
    return total;
  }

  Future<void> muatProduk() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      _semuaProduk = await _db.ambilSemuaProduk();
    } catch (e) {
      errorMessage = 'Gagal memuat data: $e';
    }
    isLoading = false;
    notifyListeners();
  }

  void cari(String kata) {
    kataKunci = kata;
    notifyListeners();
  }

  Future<void> tambahProduk(Produk produk) async {
    await _db.tambahProduk(produk);
    await muatProduk();
  }

  Future<void> ubahProduk(Produk produk) async {
    await _db.ubahProduk(produk);
    await muatProduk();
  }

  Future<void> hapusProduk(int id) async {
    await _db.hapusProduk(id);
    _keranjang.remove(id);
    await muatProduk();
  }

  void tambahKeKeranjang(Produk produk) {
    if (produk.id == null) return;
    _keranjang[produk.id!] = (_keranjang[produk.id!] ?? 0) + 1;
    notifyListeners();
  }

  void kurangiKeranjang(Produk produk) {
    if (produk.id == null) return;
    final jumlah = _keranjang[produk.id!] ?? 0;
    if (jumlah <= 1) {
      _keranjang.remove(produk.id!);
    } else {
      _keranjang[produk.id!] = jumlah - 1;
    }
    notifyListeners();
  }

  int jumlahDiKeranjang(Produk produk) => _keranjang[produk.id] ?? 0;

  void kosongkanKeranjang() {
    _keranjang.clear();
    notifyListeners();
  }
}