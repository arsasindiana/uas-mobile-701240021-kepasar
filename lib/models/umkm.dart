class Umkm {
  final int? id;
  final String nama;
  final String kategori;
  final String daerah;
  final String alamat;
  final String deskripsi;
  final String whatsapp;
  final bool favorit;

  const Umkm({
    this.id,
    required this.nama,
    required this.kategori,
    required this.daerah,
    required this.alamat,
    required this.deskripsi,
    required this.whatsapp,
    this.favorit = false,
  });

  Umkm copyWith({
    int? id,
    String? nama,
    String? kategori,
    String? daerah,
    String? alamat,
    String? deskripsi,
    String? whatsapp,
    bool? favorit,
  }) {
    return Umkm(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      kategori: kategori ?? this.kategori,
      daerah: daerah ?? this.daerah,
      alamat: alamat ?? this.alamat,
      deskripsi: deskripsi ?? this.deskripsi,
      whatsapp: whatsapp ?? this.whatsapp,
      favorit: favorit ?? this.favorit,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kategori': kategori,
      'daerah': daerah,
      'alamat': alamat,
      'deskripsi': deskripsi,
      'whatsapp': whatsapp,
      'favorit': favorit ? 1 : 0,
    };
  }

  factory Umkm.fromMap(Map<String, dynamic> map) {
    return Umkm(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kategori: map['kategori'] as String,
      daerah: map['daerah'] as String,
      alamat: map['alamat'] as String,
      deskripsi: map['deskripsi'] as String,
      whatsapp: map['whatsapp'] as String,
      favorit: (map['favorit'] as int? ?? 0) == 1,
    );
  }

  Map<String, dynamic> toJson() => toMap();

  factory Umkm.fromJson(Map<String, dynamic> json) => Umkm.fromMap(json);
}
