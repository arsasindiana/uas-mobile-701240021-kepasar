import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/umkm.dart';
import '../providers/umkm_provider.dart';
import '../screens/detail_screen.dart';
import '../utils/konstanta.dart';
import 'foto_umkm.dart';

/// Kartu UMKM berbentuk daftar (dipakai di halaman daftar dan favorit).
class UmkmCard extends StatelessWidget {
  const UmkmCard({super.key, required this.umkm});

  final Umkm umkm;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailScreen(umkm: umkm)),
          );
        },
        child: Row(
          children: [
            SizedBox(
              width: 96,
              height: 96,
              child: FotoUmkm(path: umkm.foto),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      umkm.nama,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: kHijauTua,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${umkm.kategori} · ${umkm.daerah}',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                umkm.favorit ? Icons.favorite : Icons.favorite_border,
                color: umkm.favorit ? Colors.red : null,
              ),
              onPressed: () =>
                  context.read<UmkmProvider>().toggleFavorit(umkm),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kartu UMKM berfoto besar (dipakai di grid Beranda).
class UmkmKartuFoto extends StatelessWidget {
  const UmkmKartuFoto({super.key, required this.umkm});

  final Umkm umkm;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailScreen(umkm: umkm)),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: FotoUmkm(path: umkm.foto),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    umkm.nama,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: kHijauTua,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    umkm.kategori,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
