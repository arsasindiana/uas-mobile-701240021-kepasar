import 'package:flutter/foundation.dart';

import '../models/umkm.dart';
import '../services/database_service.dart';

enum StatusData { memuat, siap, galat }

class UmkmProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  List<Umkm> _semua = [];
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
          u.daerah.toLowerCase().contains(_kata);
      return cocokKategori && cocokKata;
    }).toList();
  }

  List<Umkm> get favorit => _semua.where((u) => u.favorit).toList();

  void setKategori(String kategori) {
    _kategori = kategori;
    _kata = '';
    notifyListeners();
  }

  void cari(String kata) {
    _kata = kata.trim().toLowerCase();
    notifyListeners();
  }

  Future<void> muat() async {
    _status = StatusData.memuat;
    notifyListeners();
    try {
      _semua = await _db.semua();
      _status = StatusData.siap;
    } catch (e) {
      _pesanGalat = e.toString();
      _status = StatusData.galat;
    }
    notifyListeners();
  }

  Future<bool> tambah(Umkm u) => _jalankan(() async {
        await _db.tambah(u);
      });

  Future<bool> ubah(Umkm u) => _jalankan(() async {
        await _db.ubah(u);
      });

  Future<bool> hapus(int id) => _jalankan(() async {
        await _db.hapus(id);
      });

  Future<bool> toggleFavorit(Umkm u) => ubah(u.copyWith(favorit: !u.favorit));

  Future<bool> _jalankan(Future<void> Function() aksi) async {
    try {
      await aksi();
      _semua = await _db.semua();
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
