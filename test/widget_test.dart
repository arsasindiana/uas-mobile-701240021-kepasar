import 'package:flutter_test/flutter_test.dart';
import 'package:kepasar/models/produk.dart';
import 'package:kepasar/models/umkm.dart';
import 'package:kepasar/utils/format.dart';

void main() {
  test('normalisasiWa mengubah awalan 0 menjadi 62', () {
    expect(normalisasiWa('0812-3456-7890'), '6281234567890');
  });

  test('rupiah memberi pemisah ribuan', () {
    expect(rupiah(100000), 'Rp100.000');
    expect(rupiah(25000), 'Rp25.000');
    expect(rupiah(450000), 'Rp450.000');
  });

  test('Umkm toMap dan fromMap saling konsisten', () {
    const u = Umkm(
      id: 1,
      nama: 'Batik Tanjung Raya',
      kategori: 'Fashion',
      daerah: 'Kota Jambi',
      alamat: 'Jl. Contoh No. 1',
      deskripsi: 'Kain batik khas Jambi',
      whatsapp: '6281234567890',
      foto: 'assets/images/foto-batikkita.jpg',
      favorit: true,
    );
    final hasil = Umkm.fromMap(u.toMap());
    expect(hasil.id, 1);
    expect(hasil.nama, 'Batik Tanjung Raya');
    expect(hasil.foto, 'assets/images/foto-batikkita.jpg');
    expect(hasil.favorit, true);
  });

  test('Produk toMap dan fromMap saling konsisten', () {
    const p = Produk(id: 2, umkmId: 1, nama: 'Kain Batik Jambi', harga: 100000);
    final hasil = Produk.fromMap(p.toMap());
    expect(hasil.umkmId, 1);
    expect(hasil.nama, 'Kain Batik Jambi');
    expect(hasil.harga, 100000);
  });
}
