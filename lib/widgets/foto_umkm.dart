import 'dart:io';

import 'package:flutter/material.dart';

import '../utils/konstanta.dart';

/// Menampilkan foto UMKM: dari aset aplikasi, dari file galeri, atau ikon pengganti.
class FotoUmkm extends StatelessWidget {
  const FotoUmkm({super.key, required this.path, this.fit = BoxFit.cover});

  final String path;
  final BoxFit fit;

  Widget _kosong() {
    return Container(
      color: kKuning.withAlpha(60),
      alignment: Alignment.center,
      child: const Icon(Icons.storefront, color: kHijau, size: 40),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) return _kosong();
    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        fit: fit,
        errorBuilder: (context, error, stack) => _kosong(),
      );
    }
    return Image.file(
      File(path),
      fit: fit,
      errorBuilder: (context, error, stack) => _kosong(),
    );
  }
}
