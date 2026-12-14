/// Produk yang dijual oleh satu UMKM (relasi: satu UMKM punya banyak produk).
class Produk {
  final int? id;
  final int umkmId;
  final String nama;
  final int harga;

  const Produk({
    this.id,
    this.umkmId = 0,
    required this.nama,
    required this.harga,
  });

  Produk copyWith({int? id, int? umkmId, String? nama, int? harga}) {
    return Produk(
      id: id ?? this.id,
      umkmId: umkmId ?? this.umkmId,
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'umkm_id': umkmId,
      'nama': nama,
      'harga': harga,
    };
  }

  factory Produk.fromMap(Map<String, dynamic> map) {
    return Produk(
      id: map['id'] as int?,
      umkmId: map['umkm_id'] as int,
      nama: map['nama'] as String,
      harga: map['harga'] as int,
    );
  }

  Map<String, dynamic> toJson() => toMap();

  factory Produk.fromJson(Map<String, dynamic> json) => Produk.fromMap(json);
}
