import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/umkm_provider.dart';
import '../utils/konstanta.dart';
import '../widgets/status_view.dart';
import '../widgets/umkm_card.dart';

class FavoritScreen extends StatelessWidget {
  const FavoritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.watch<UmkmProvider>().favorit;
    return Scaffold(
      backgroundColor: kKrem,
      appBar: AppBar(
        title: const Text('UMKM Favorit'),
        backgroundColor: kHijau,
        foregroundColor: Colors.white,
      ),
      body: data.isEmpty
          ? const KeadaanKosong(
              pesan: 'Belum ada favorit.\nTekan ikon hati pada UMKM untuk menyimpannya.',
              ikon: Icons.favorite_border,
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: data.length,
              itemBuilder: (context, i) => UmkmCard(umkm: data[i]),
            ),
    );
  }
}
