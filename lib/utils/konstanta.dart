import 'package:flutter/material.dart';

const Color kHijau = Color(0xFF006155);
const Color kHijauTua = Color(0xFF004A41);
const Color kKuning = Color(0xFFF8D438);
const Color kKrem = Color(0xFFF7FAF7);

const List<String> kKategori = ['Kuliner', 'Fashion', 'Kerajinan', 'Produk Lokal'];

const List<String> kDaerah = [
  'Kota Jambi',
  'Muaro Jambi',
  'Batanghari',
  'Bungo',
  'Tebo',
  'Sarolangun',
  'Merangin',
  'Kerinci',
  'Sungai Penuh',
  'Tanjung Jabung Barat',
  'Tanjung Jabung Timur',
];

const Map<String, String> kGambarKategori = {
  'Kuliner': 'assets/images/kotak-kuliner.png',
  'Fashion': 'assets/images/kotak-fashion.png',
  'Kerajinan': 'assets/images/kotak-kerajinan.png',
  'Produk Lokal': 'assets/images/kotak-lokal.png',
};

const Map<String, IconData> kIkonKategori = {
  'Kuliner': Icons.restaurant,
  'Fashion': Icons.checkroom,
  'Kerajinan': Icons.palette,
  'Produk Lokal': Icons.store,
};
