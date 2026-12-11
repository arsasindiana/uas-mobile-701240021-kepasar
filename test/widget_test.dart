import 'package:flutter_test/flutter_test.dart';
import 'package:kepasar/models/umkm.dart';
import 'package:kepasar/utils/format.dart';

void main() {
  test('normalisasiWa mengubah awalan 0 menjadi 62', () {
    expect(normalisasiWa('0812-3456-7890'), '6281234567890');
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
      favorit: true,
    );
    final hasil = Umkm.fromMap(u.toMap());
    expect(hasil.id, 1);
    expect(hasil.nama, 'Batik Tanjung Raya');
    expect(hasil.favorit, true);
  });
}