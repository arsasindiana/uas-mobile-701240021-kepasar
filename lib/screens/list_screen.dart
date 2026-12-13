import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/umkm_provider.dart';
import '../utils/konstanta.dart';
import '../widgets/status_view.dart';
import '../widgets/umkm_card.dart';
import 'form_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key, this.kataAwal = ''});

  /// Kata pencarian yang dikirim dari halaman Beranda (boleh kosong).
  final String kataAwal;

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  late final TextEditingController _cari;

  @override
  void initState() {
    super.initState();
    _cari = TextEditingController(text: widget.kataAwal);
  }

  @override
  void dispose() {
    _cari.dispose();
    super.dispose();
  }

  Widget _isi(UmkmProvider p) {
    switch (p.status) {
      case StatusData.memuat:
        return const Center(child: CircularProgressIndicator());
      case StatusData.galat:
        return KeadaanGalat(
          pesan: p.pesanGalat,
          onCoba: () => context.read<UmkmProvider>().muat(),
        );
      case StatusData.siap:
        final data = p.tampil;
        if (data.isEmpty) {
          return const KeadaanKosong(
            pesan:
                'Belum ada UMKM yang cocok.\nCoba ganti kata kunci atau kategori.',
            ikon: Icons.search_off,
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 88),
          itemCount: data.length,
          itemBuilder: (context, i) => UmkmCard(umkm: data[i]),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<UmkmProvider>();
    return Scaffold(
      backgroundColor: kKrem,
      appBar: AppBar(
        title: const Text('Daftar UMKM'),
        backgroundColor: kHijau,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _cari,
              decoration: InputDecoration(
                hintText: 'Cari nama atau daerah',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (v) => context.read<UmkmProvider>().cari(v),
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: ['Semua', ...kKategori].map((k) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(k),
                    selected: p.kategori == k,
                    onSelected: (_) {
                      _cari.clear();
                      context.read<UmkmProvider>().setKategori(k);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(child: _isi(p)),
        ],
      ),
    );
  }
}
