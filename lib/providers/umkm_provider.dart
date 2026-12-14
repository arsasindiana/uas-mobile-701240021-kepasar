import 'package:flutter/foundation.dart';

import '../models/produk.dart';
import '../models/umkm.dart';
import '../services/database_service.dart';

enum StatusData { memuat, siap, galat }

class UmkmProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  List<Umkm> _semua = [];
  Map<int, List<Produk>> _produk = {};
  StatusData _status = StatusData.memuat;
  String _pesanGalat = '';
  String _kategori = 'Semua';
  String _kata = '';

  List<Umkm> get semua => _semua;
  StatusData get status => _status;
  String get pesanGalat => _pesanGalat;
  String get kategori => _kategori;

  /// Daftar yang sudah disaring oleh kategori dan kata pencarian.
  List<Umkm> get tampil {
    return _semua.where((u) {
      final cocokKategori = _kategori == 'Semua' || u.kategori == _kategori;
      final cocokKata = _kata.isEmpty ||
          u.nama.toLowerCase().contains(_kata) ||
          u.daerah.toLowerCase().contains(_kata) ||
          _produkCocok(u, _kata);
      return cocokKategori && cocokKata;
    }).toList();
  }

  bool _produkCocok(Umkm u, String kata) {
    return produkDari(u.id).any((p) => p.nama.toLowerCase().contains(kata));
  }

  List<Umkm> get favorit => _semua.where((u) => u.favorit).toList();

  List<Produk> produkDari(int? umkmId) => _produk[umkmId] ?? const [];

  void setKategori(String kategori) {
    _kategori = kategori;
    _kata = '';
    notifyListeners();
  }

  void cari(String kata) {
    _kata = kata.trim().toLowerCase();
    notifyListeners();
  }

  Future<void> _ambilData() async {
    _semua = await _db.semuaUmkm();
    final semuaProduk = await _db.semuaProduk();
    final peta = <int, List<Produk>>{};
    for (final p in semuaProduk) {
      peta.putIfAbsent(p.umkmId, () => []).add(p);
    }
    _produk = peta;
  }

  Future<void> muat() async {
    _status = StatusData.memuat;
    notifyListeners();
    try {
      await _ambilData();
      _status = StatusData.siap;
    } catch (e) {
      _pesanGalat = e.toString();
      _status = StatusData.galat;
    }
    notifyListeners();
  }

  // ---------- UMKM ----------

  Future<bool> tambah(Umkm u) => _jalankan(() async {
        await _db.tambahUmkm(u);
      });

  Future<bool> ubah(Umkm u) => _jalankan(() async {
        await _db.ubahUmkm(u);
      });

  Future<bool> hapus(int id) => _jalankan(() async {
        await _db.hapusUmkm(id);
      });

  Future<bool> toggleFavorit(Umkm u) => ubah(u.copyWith(favorit: !u.favorit));

  // ---------- Produk ----------

  Future<bool> tambahProduk(Produk p) => _jalankan(() async {
        await _db.tambahProduk(p);
      });

  Future<bool> ubahProduk(Produk p) => _jalankan(() async {
        await _db.ubahProduk(p);
      });

  Future<bool> hapusProduk(int id) => _jalankan(() async {
        await _db.hapusProduk(id);
      });

  Future<bool> _jalankan(Future<void> Function() aksi) async {
    try {
      await aksi();
      await _ambilData();
      _status = StatusData.siap;
      notifyListeners();
      return true;
    } catch (e) {
      _pesanGalat = e.toString();
      notifyListeners();
      return false;
    }
  }
}
