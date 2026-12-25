import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/produk.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'biledku.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE produk(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT,
            kategori TEXT,
            harga INTEGER,
            stok INTEGER,
            deskripsi TEXT
          )
        ''');
        await _isiDataAwal(db);
      },
    );
  }

  Future<void> _isiDataAwal(Database db) async {
    final dataAwal = [
      Produk(nama: 'Biled AES Turbo SE 2.5 Inch', kategori: 'Projector', harga: 850000, stok: 10, deskripsi: 'Projector biled 2.5 inch, cahaya fokus, cocok motor dan mobil.'),
      Produk(nama: 'Biled Matrix X1 1.5 Inch', kategori: 'Projector', harga: 450000, stok: 15, deskripsi: 'Ukuran kecil, pemasangan mudah, terang untuk harian.'),
      Produk(nama: 'Shroud BMW Classic', kategori: 'Aksesoris', harga: 150000, stok: 20, deskripsi: 'Shroud model BMW dengan ring angel eyes.'),
      Produk(nama: 'Relay Set Biled PNP', kategori: 'Kelistrikan', harga: 120000, stok: 25, deskripsi: 'Kabel relay plug and play, aman untuk aki.'),
    ];
    for (final produk in dataAwal) {
      await db.insert('produk', produk.toMap());
    }
  }

  Future<List<Produk>> ambilSemuaProduk() async {
    final db = await database;
    final hasil = await db.query('produk', orderBy: 'id DESC');
    return hasil.map((map) => Produk.fromMap(map)).toList();
  }

  Future<int> tambahProduk(Produk produk) async {
    final db = await database;
    return db.insert('produk', produk.toMap());
  }

  Future<int> ubahProduk(Produk produk) async {
    final db = await database;
    return db.update('produk', produk.toMap(), where: 'id = ?', whereArgs: [produk.id]);
  }

  Future<int> hapusProduk(int id) async {
    final db = await database;
    return db.delete('produk', where: 'id = ?', whereArgs: [id]);
  }
}