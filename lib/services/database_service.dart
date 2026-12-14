import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/produk.dart';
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
    // Nama file baru (v2) supaya tidak bentrok dengan database versi lama.
    final path = join(await getDatabasesPath(), 'kepasar_v2.db');
    return openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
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
            foto TEXT NOT NULL DEFAULT '',
            link_blog TEXT NOT NULL DEFAULT '',
            favorit INTEGER NOT NULL DEFAULT 0
          )
        ''');
        await db.execute('''
          CREATE TABLE produk (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            umkm_id INTEGER NOT NULL,
            nama TEXT NOT NULL,
            harga INTEGER NOT NULL,
            FOREIGN KEY (umkm_id) REFERENCES umkm (id) ON DELETE CASCADE
          )
        ''');
        for (final awal in _dataAwal) {
          final map = awal.umkm.toMap();
          map.remove('id');
          final idBaru = await db.insert('umkm', map);
          for (final p in awal.produk) {
            await db.insert('produk', {
              'umkm_id': idBaru,
              'nama': p.nama,
              'harga': p.harga,
            });
          }
        }
      },
    );
  }

  // ---------- UMKM ----------

  Future<List<Umkm>> semuaUmkm() async {
    final db = await database;
    final rows = await db.query('umkm', orderBy: 'id ASC');
    return rows.map(Umkm.fromMap).toList();
  }

  Future<int> tambahUmkm(Umkm u) async {
    final db = await database;
    final map = u.toMap();
    map.remove('id');
    return db.insert('umkm', map);
  }

  Future<int> ubahUmkm(Umkm u) async {
    final db = await database;
    return db.update('umkm', u.toMap(), where: 'id = ?', whereArgs: [u.id]);
  }

  Future<int> hapusUmkm(int id) async {
    final db = await database;
    // Produk ikut terhapus lewat ON DELETE CASCADE, ini pengaman tambahan.
    await db.delete('produk', where: 'umkm_id = ?', whereArgs: [id]);
    return db.delete('umkm', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Produk ----------

  Future<List<Produk>> semuaProduk() async {
    final db = await database;
    final rows = await db.query('produk', orderBy: 'id ASC');
    return rows.map(Produk.fromMap).toList();
  }

  Future<int> tambahProduk(Produk p) async {
    final db = await database;
    final map = p.toMap();
    map.remove('id');
    return db.insert('produk', map);
  }

  Future<int> ubahProduk(Produk p) async {
    final db = await database;
    return db.update('produk', p.toMap(), where: 'id = ?', whereArgs: [p.id]);
  }

  Future<int> hapusProduk(int id) async {
    final db = await database;
    return db.delete('produk', where: 'id = ?', whereArgs: [id]);
  }
}

class _Awal {
  const _Awal(this.umkm, this.produk);
  final Umkm umkm;
  final List<Produk> produk;
}

const String _wa = '6281522757035';
const String _blog = 'https://kepasarjambiofficial.blogspot.com/2026/10/';

// Data awal diambil dari postingan di blog Kepasar.
const List<_Awal> _dataAwal = [
  _Awal(
    Umkm(
      nama: 'Batik & Tenun Jambi',
      kategori: 'Produk Lokal',
      daerah: 'Kota Jambi',
      alamat: 'Jambi',
      deskripsi:
          'Produk kerajinan dan tekstil lokal bernilai budaya: batik Jambi, kain tenun, hingga songket. Cocok untuk pakaian, selendang, pelengkap acara, dan oleh-oleh khas Jambi.',
      whatsapp: _wa,
      foto: 'assets/images/foto-batik-tenun.jpg',
      linkBlog: '${_blog}batik-tenun-jambi-kain-tradisional-jambi.html',
    ),
    [
      Produk(nama: 'Kain Batik Jambi', harga: 100000),
      Produk(nama: 'Kain Tenun Jambi', harga: 150000),
      Produk(nama: 'Kain Songket Jambi', harga: 200000),
      Produk(nama: 'Selendang Tenun', harga: 85000),
      Produk(nama: 'Paket Kain Tradisional Jambi', harga: 250000),
    ],
  ),
  _Awal(
    Umkm(
      nama: 'Teh & Kopi Jambi',
      kategori: 'Produk Lokal',
      daerah: 'Kota Jambi',
      alamat: 'Jambi',
      deskripsi:
          'Teh Kayu Aro dari perkebunan Kerinci dan Kopi Cap AAA, produk kopi lokal yang ikonik di Jambi. Cocok dinikmati sehari-hari atau dijadikan oleh-oleh.',
      whatsapp: _wa,
      foto: 'assets/images/foto-teh-kopi.jpg',
      linkBlog: '${_blog}teh-kayu-aro-kopi-cap-aaa-produk-lokal.html',
    ),
    [
      Produk(nama: 'Kopi Cap AAA', harga: 35000),
      Produk(nama: 'Teh Kayu Aro', harga: 30000),
      Produk(nama: 'Kopi Bubuk Jambi 250 gram', harga: 40000),
      Produk(nama: 'Paket Kopi & Teh Jambi', harga: 65000),
    ],
  ),
  _Awal(
    Umkm(
      nama: 'Dodol Kita Jambi',
      kategori: 'Kuliner',
      daerah: 'Kota Jambi',
      alamat: 'Jambi',
      deskripsi:
          'UMKM kuliner yang menyediakan olahan dodol dengan cita rasa khas dan pilihan rasa beragam. Cocok sebagai camilan dan oleh-oleh.',
      whatsapp: _wa,
      foto: 'assets/images/foto-dodol-kita.jpg',
      linkBlog: '${_blog}dodol-kita-jambi-dodol-olahan-nanas.html',
    ),
    [
      Produk(nama: 'Dodol Nanas', harga: 25000),
      Produk(nama: 'Dodol Durian', harga: 30000),
      Produk(nama: 'Dodol Ketan', harga: 25000),
      Produk(nama: 'Paket Dodol Campur', harga: 40000),
    ],
  ),
  _Awal(
    Umkm(
      nama: 'Dapur Jambi',
      kategori: 'Kuliner',
      daerah: 'Kota Jambi',
      alamat: 'Jambi',
      deskripsi:
          'UMKM kuliner yang menyediakan kue dan camilan tradisional untuk dinikmati bersama keluarga atau dijadikan oleh-oleh.',
      whatsapp: _wa,
      foto: 'assets/images/foto-dapur-jambi.jpg',
      linkBlog: '${_blog}kue-camilan-tradisional-dapur-jambi.html',
    ),
    [
      Produk(nama: 'Kue Tradisional Box', harga: 25000),
      Produk(nama: 'Kue Basah Campur', harga: 20000),
      Produk(nama: 'Bolu Tradisional', harga: 25000),
      Produk(nama: 'Kue Kering', harga: 30000),
      Produk(nama: 'Paket Camilan Tradisional', harga: 40000),
    ],
  ),
  _Awal(
    Umkm(
      nama: 'BatikKita Jambi',
      kategori: 'Fashion',
      daerah: 'Kota Jambi',
      alamat: 'Jambi',
      deskripsi:
          'UMKM fashion dengan berbagai pilihan pakaian batik yang nyaman untuk acara formal maupun sehari-hari, tersedia untuk pria dan wanita.',
      whatsapp: _wa,
      foto: 'assets/images/foto-batikkita.jpg',
      linkBlog: '${_blog}batik-jambi-batikkita-jambi.html',
    ),
    [
      Produk(nama: 'Kemeja Batik Pria', harga: 85000),
      Produk(nama: 'Blouse Batik Wanita', harga: 90000),
      Produk(nama: 'Dress Batik', harga: 120000),
      Produk(nama: 'Kain Batik', harga: 75000),
    ],
  ),
  _Awal(
    Umkm(
      nama: 'LangkahKita Jambi',
      kategori: 'Fashion',
      daerah: 'Kota Jambi',
      alamat: 'Jambi',
      deskripsi:
          'UMKM fashion yang menyediakan sepatu, sandal, dan heels untuk pria maupun wanita, untuk sehari-hari, bekerja, atau menghadiri acara.',
      whatsapp: _wa,
      foto: 'assets/images/foto-langkahkita.jpg',
      linkBlog: '${_blog}sepatu-sandal-langkahkita-jambi.html',
    ),
    [
      Produk(nama: 'Sneakers Pria', harga: 130000),
      Produk(nama: 'Sneakers Wanita', harga: 120000),
      Produk(nama: 'Sandal Pria', harga: 65000),
      Produk(nama: 'Sandal Wanita', harga: 55000),
      Produk(nama: 'Heels Wanita', harga: 100000),
      Produk(nama: 'Flat Shoes', harga: 75000),
    ],
  ),
  _Awal(
    Umkm(
      nama: 'Buket Bunga Handmade',
      kategori: 'Kerajinan',
      daerah: 'Kota Jambi',
      alamat: 'Mendalo, Jambi',
      deskripsi:
          'Toko florist dengan buket bunga handmade yang disusun menarik, cocok untuk hadiah ulang tahun, wisuda, dan perayaan lainnya.',
      whatsapp: _wa,
      foto: 'assets/images/foto-buket.jpg',
      linkBlog: '${_blog}buket-bunga-handmade.html',
    ),
    [
      Produk(nama: 'Buket Bunga Mini', harga: 35000),
      Produk(nama: 'Buket Bunga Medium', harga: 50000),
      Produk(nama: 'Buket Bunga Premium', harga: 75000),
    ],
  ),
  _Awal(
    Umkm(
      nama: 'Anyaman Jambi',
      kategori: 'Kerajinan',
      daerah: 'Kota Jambi',
      alamat: 'Pasar Angso Duo, Jambi',
      deskripsi:
          'Kerajinan anyaman dari rotan, bambu, dan bahan alami lain: furnitur, perlengkapan rumah, dan dekorasi bernuansa natural.',
      whatsapp: _wa,
      foto: 'assets/images/foto-anyaman.jpg',
      linkBlog: '${_blog}anyaman-jambi-kerajinan-umkm-lokal.html',
    ),
    [
      Produk(nama: 'Kursi Anyaman', harga: 250000),
      Produk(nama: 'Lemari Anyaman', harga: 450000),
      Produk(nama: 'Lampu Gantung Anyaman', harga: 150000),
      Produk(nama: 'Keranjang Anyaman', harga: 50000),
      Produk(nama: 'Pernak-pernik Anyaman', harga: 25000),
    ],
  ),
];
