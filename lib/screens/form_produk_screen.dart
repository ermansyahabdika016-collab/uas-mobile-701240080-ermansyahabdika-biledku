import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/produk.dart';
import '../providers/produk_provider.dart';

class FormProdukScreen extends StatefulWidget {
  final Produk? produk;

  const FormProdukScreen({super.key, this.produk});

  @override
  State<FormProdukScreen> createState() => _FormProdukScreenState();
}

class _FormProdukScreenState extends State<FormProdukScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaController;
  late final TextEditingController _kategoriController;
  late final TextEditingController _hargaController;
  late final TextEditingController _stokController;
  late final TextEditingController _deskripsiController;

  bool get _modeEdit => widget.produk != null;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.produk?.nama ?? '');
    _kategoriController = TextEditingController(text: widget.produk?.kategori ?? '');
    _hargaController = TextEditingController(text: widget.produk?.harga.toString() ?? '');
    _stokController = TextEditingController(text: widget.produk?.stok.toString() ?? '');
    _deskripsiController = TextEditingController(text: widget.produk?.deskripsi ?? '');
  }

  @override
  void dispose() {
    _namaController.dispose();
    _kategoriController.dispose();
    _hargaController.dispose();
    _stokController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    final produk = Produk(
      id: widget.produk?.id,
      nama: _namaController.text.trim(),
      kategori: _kategoriController.text.trim(),
      harga: int.parse(_hargaController.text.trim()),
      stok: int.parse(_stokController.text.trim()),
      deskripsi: _deskripsiController.text.trim(),
    );

    final provider = context.read<ProdukProvider>();
    if (_modeEdit) {
      await provider.ubahProduk(produk);
    } else {
      await provider.tambahProduk(produk);
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_modeEdit ? 'Ubah Produk' : 'Tambah Produk')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: 'Nama Produk', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'Nama wajib diisi';
                  if (value.trim().length < 3) return 'Nama minimal 3 huruf';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _kategoriController,
                decoration: const InputDecoration(labelText: 'Kategori', hintText: 'Projector / Aksesoris / Kelistrikan', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'Kategori wajib diisi';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Harga', hintText: '850000', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'Harga wajib diisi';
                  final harga = int.tryParse(value.trim());
                  if (harga == null) return 'Harga harus angka';
                  if (harga <= 0) return 'Harga harus lebih dari 0';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stokController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Stok', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'Stok wajib diisi';
                  final stok = int.tryParse(value.trim());
                  if (stok == null) return 'Stok harus angka';
                  if (stok < 0) return 'Stok tidak boleh minus';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'Deskripsi wajib diisi';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _simpan,
                child: Text(_modeEdit ? 'Simpan Perubahan' : 'Tambah Produk'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}