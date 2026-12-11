import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/umkm.dart';
import '../providers/umkm_provider.dart';
import '../utils/konstanta.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.umkm});

  /// Data dikirim dari halaman daftar.
  final Umkm umkm;

  Future<void> _hubungi(BuildContext context, Umkm u) async {
    final messenger = ScaffoldMessenger.of(context);
    final pesan = Uri.encodeComponent('Halo ${u.nama}, saya lihat usaha Anda di Kepasar.');
    final uri = Uri.parse('https://wa.me/${u.whatsapp}?text=$pesan');
    bool berhasil = false;
    try {
      berhasil = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      berhasil = false;
    }
    if (!berhasil) {
      messenger.showSnackBar(
        const SnackBar(content: Text('WhatsApp tidak bisa dibuka')),
      );
    }
  }

  Future<void> _hapus(BuildContext context, Umkm u) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus UMKM?'),
        content: Text('Data "${u.nama}" akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) return;
    if (!context.mounted) return;

    final provider = context.read<UmkmProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final ok = await provider.hapus(u.id!);
    if (ok) {
      navigator.pop();
      messenger.showSnackBar(const SnackBar(content: Text('UMKM dihapus')));
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text('Gagal menghapus: ${provider.pesanGalat}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Ambil data terbaru dari Provider (misalnya setelah diubah atau difavoritkan).
    final provider = context.watch<UmkmProvider>();
    final u = provider.semua.firstWhere(
      (x) => x.id == umkm.id,
      orElse: () => umkm,
    );

    return Scaffold(
      backgroundColor: kKrem,
      appBar: AppBar(
        title: const Text('Detail UMKM'),
        backgroundColor: kHijau,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Ubah',
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FormScreen(umkm: u)),
              );
            },
          ),
          IconButton(
            tooltip: 'Hapus',
            icon: const Icon(Icons.delete),
            onPressed: () => _hapus(context, u),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: kKuning,
                child: Icon(kIkonKategori[u.kategori] ?? Icons.store,
                    size: 32, color: kHijauTua),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(u.nama,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    Text('${u.kategori} · ${u.daerah}'),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  u.favorit ? Icons.favorite : Icons.favorite_border,
                  color: u.favorit ? Colors.red : null,
                ),
                onPressed: () => provider.toggleFavorit(u),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Tentang usaha',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(u.deskripsi),
          const SizedBox(height: 16),
          const Text('Alamat', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(u.alamat),
          const SizedBox(height: 16),
          const Text('WhatsApp', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('+${u.whatsapp}'),
          const SizedBox(height: 28),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF25D366),
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: () => _hubungi(context, u),
            icon: const Icon(Icons.chat),
            label: const Text('Pesan via WhatsApp'),
          ),
        ],
      ),
    );
  }
}
