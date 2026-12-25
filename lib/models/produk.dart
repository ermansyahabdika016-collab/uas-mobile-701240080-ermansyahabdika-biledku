class Produk {
  final int? id;
  final String nama;
  final String kategori;
  final int harga;
  final int stok;
  final String deskripsi;

  Produk({
    this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.stok,
    required this.deskripsi,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kategori': kategori,
      'harga': harga,
      'stok': stok,
      'deskripsi': deskripsi,
    };
  }

  factory Produk.fromMap(Map<String, dynamic> map) {
    return Produk(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kategori: map['kategori'] as String,
      harga: map['harga'] as int,
      stok: map['stok'] as int,
      deskripsi: map['deskripsi'] as String,
    );
  }

  Produk copyWith({
    int? id,
    String? nama,
    String? kategori,
    int? harga,
    int? stok,
    String? deskripsi,
  }) {
    return Produk(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      kategori: kategori ?? this.kategori,
      harga: harga ?? this.harga,
      stok: stok ?? this.stok,
      deskripsi: deskripsi ?? this.deskripsi,
    );
  }
}