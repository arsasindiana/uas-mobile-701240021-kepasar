import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/umkm.dart';
import '../providers/umkm_provider.dart';
import '../screens/detail_screen.dart';
import '../utils/konstanta.dart';

class UmkmCard extends StatelessWidget {
  const UmkmCard({super.key, required this.umkm});

  final Umkm umkm;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: kKuning,
          child: Icon(kIkonKategori[umkm.kategori] ?? Icons.store,
              color: kHijauTua),
        ),
        title: Text(umkm.nama,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${umkm.kategori} · ${umkm.daerah}'),
        trailing: IconButton(
          icon: Icon(
            umkm.favorit ? Icons.favorite : Icons.favorite_border,
            color: umkm.favorit ? Colors.red : null,
          ),
          onPressed: () => context.read<UmkmProvider>().toggleFavorit(umkm),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailScreen(umkm: umkm)),
          );
        },
      ),
    );
  }
}
