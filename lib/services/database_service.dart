import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/umkm.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _buka();
    return _db!;
  }

  Future<Database> _buka() async {
    final path = join(await getDatabasesPath(), 'kepasar.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE umkm (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT NOT NULL,
            kategori TEXT NOT NULL,
            daerah TEXT NOT NULL,
            alamat TEXT NOT NULL,
            deskripsi TEXT NOT NULL,
            whatsapp TEXT NOT NULL,
            favorit INTEGER NOT NULL DEFAULT 0
          )
        ''');
        for (final u in _dataContoh) {
          final map = u.toMap();
          map.remove('id');
          await db.insert('umkm', map);
        }
      },
    );
  }

  Future<List<Umkm>> semua() async {
    final db = await database;
    final rows = await db.query('umkm', orderBy: 'nama COLLATE NOCASE');
    return rows.map(Umkm.fromMap).toList();
  }

  Future<int> tambah(Umkm u) async {
    final db = await database;
    final map = u.toMap();
    map.remove('id');
    return db.insert('umkm', map);
  }

  Future<int> ubah(Umkm u) async {
    final db = await database;
    return db.update('umkm', u.toMap(), where: 'id = ?', whereArgs: [u.id]);
  }

  Future<int> hapus(int id) async {
    final db = await database;
    return db.delete('umkm', where: 'id = ?', whereArgs: [id]);
  }
}

// Data contoh awal. Ganti dengan data UMKM mitra Kepasar yang sebenarnya.
const List<Umkm> _dataContoh = [
  Umkm(
    nama: 'Batik Tanjung Raya',
    kategori: 'Fashion',
    daerah: 'Kota Jambi',
    alamat: 'Jl. Contoh No. 1, Kota Jambi',
    deskripsi: 'Kain dan pakaian batik motif khas Jambi.',
    whatsapp: '6281200000001',
  ),
  Umkm(
    nama: 'Tenun Jambi Sari',
    kategori: 'Kerajinan',
    daerah: 'Batanghari',
    alamat: 'Jl. Contoh No. 2, Batanghari',
    deskripsi: 'Kain tenun, selendang, dan songket buatan pengrajin lokal.',
    whatsapp: '6281200000002',
  ),
  Umkm(
    nama: 'Dapur Lemang Bungo',
    kategori: 'Kuliner',
    daerah: 'Bungo',
    alamat: 'Jl. Contoh No. 3, Muara Bungo',
    deskripsi: 'Lemang dan makanan khas Bungo, menerima pesanan acara.',
    whatsapp: '6281200000003',
  ),
  Umkm(
    nama: 'Kopi Kerinci Gunung',
    kategori: 'Produk Lokal',
    daerah: 'Kerinci',
    alamat: 'Jl. Contoh No. 4, Kerinci',
    deskripsi: 'Biji kopi dan bubuk kopi asli dataran tinggi Kerinci.',
    whatsapp: '6281200000004',
  ),
  Umkm(
    nama: 'Anyaman Pandan Tebo',
    kategori: 'Kerajinan',
    daerah: 'Tebo',
    alamat: 'Jl. Contoh No. 5, Tebo',
    deskripsi: 'Tikar, tas, dan topi dari anyaman pandan.',
    whatsapp: '6281200000005',
  ),
  Umkm(
    nama: 'Madu Hutan Sarolangun',
    kategori: 'Produk Lokal',
    daerah: 'Sarolangun',
    alamat: 'Jl. Contoh No. 6, Sarolangun',
    deskripsi: 'Madu hutan murni dari petani lokal.',
    whatsapp: '6281200000006',
  ),
];
