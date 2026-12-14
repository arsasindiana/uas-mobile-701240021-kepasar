import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/produk.dart';
import '../models/umkm.dart';
import '../providers/umkm_provider.dart';
import '../utils/format.dart';
import '../utils/konstanta.dart';
import '../widgets/foto_umkm.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.umkm});

  /// Data dikirim dari halaman sebelumnya.
  final Umkm umkm;

  Future<void> _buka(BuildContext context, Uri uri, String galat) async {
    final messenger = ScaffoldMessenger.of(context);
    bool berhasil = false;
    try {
      berhasil = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      berhasil = false;
    }
    if (!berhasil) {
      messenger.showSnackBar(SnackBar(content: Text(galat)));
    }
  }

  Future<void> _hubungi(BuildContext context, Umkm u) {
    final pesan = Uri.encodeComponent(
        'Halo ${u.nama}, saya lihat usaha Anda di Kepasar.');
    final uri = Uri.parse('https://wa.me/${u.whatsapp}?text=$pesan');
    return _buka(context, uri, 'WhatsApp tidak bisa dibuka');
  }

  Future<void> _hapusUmkm(BuildContext context, Umkm u) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus UMKM?'),
        content: Text(
            'Data "${u.nama}" beserta produknya akan dihapus permanen.'),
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

  Future<void> _formProduk(BuildContext context, Umkm u, [Produk? p]) async {
    final hasil = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => _ProdukDialog(produk: p),
    );
    if (hasil == null) return;
    if (!context.mounted) return;

    final provider = context.read<UmkmProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final ok = p == null
        ? await provider.tambahProduk(Produk(
            umkmId: u.id!,
            nama: hasil['nama'] as String,
            harga: hasil['harga'] as int,
          ))
        : await provider.ubahProduk(p.copyWith(
            nama: hasil['nama'] as String,
            harga: hasil['harga'] as int,
          ));
    messenger.showSnackBar(
      SnackBar(
        content: Text(
            ok ? 'Produk disimpan' : 'Gagal menyimpan: ${provider.pesanGalat}'),
      ),
    );
  }

  Future<void> _hapusProduk(BuildContext context, Produk p) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus produk?'),
        content: Text('Produk "${p.nama}" akan dihapus.'),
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
    await context.read<UmkmProvider>().hapusProduk(p.id!);
  }

  @override
  Widget build(BuildContext context) {
    // Ambil data terbaru dari Provider (setelah diubah atau difavoritkan).
    final provider = context.watch<UmkmProvider>();
    final u = provider.semua.firstWhere(
      (x) => x.id == umkm.id,
      orElse: () => umkm,
    );
    final daftarProduk = provider.produkDari(u.id);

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
            onPressed: () => _hapusUmkm(context, u),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: FotoUmkm(path: u.foto),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        u.nama,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: kHijauTua,
                        ),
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
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      avatar: Icon(kIkonKategori[u.kategori] ?? Icons.store,
                          size: 18, color: kHijauTua),
                      label: Text(u.kategori),
                      backgroundColor: kKuning.withAlpha(120),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.place, size: 20, color: kHijau),
                    const SizedBox(width: 6),
                    Expanded(child: Text('${u.alamat}, ${u.daerah}')),
                  ],
                ),
                const SizedBox(height: 16),
                Text(u.deskripsi),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Produk yang tersedia',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kHijauTua,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => _formProduk(context, u),
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah'),
                    ),
                  ],
                ),
                if (daftarProduk.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Belum ada produk. Tekan Tambah untuk menambah.'),
                  )
                else
                  ...daftarProduk.map(
                    (p) => Card(
                      margin: const EdgeInsets.only(top: 8),
                      child: ListTile(
                        title: Text(p.nama),
                        subtitle: Text(
                          rupiah(p.harga),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: kHijau,
                          ),
                        ),
                        onTap: () => _formProduk(context, u, p),
                        trailing: IconButton(
                          tooltip: 'Hapus produk',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _hapusProduk(context, p),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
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
                if (u.linkBlog.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kHijau,
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: () => _buka(
                      context,
                      Uri.parse(u.linkBlog),
                      'Blog tidak bisa dibuka',
                    ),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Lihat di blog Kepasar'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Dialog tambah atau ubah produk, dengan validasi.
class _ProdukDialog extends StatefulWidget {
  const _ProdukDialog({this.produk});

  final Produk? produk;

  @override
  State<_ProdukDialog> createState() => _ProdukDialogState();
}

class _ProdukDialogState extends State<_ProdukDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nama;
  late final TextEditingController _harga;

  @override
  void initState() {
    super.initState();
    _nama = TextEditingController(text: widget.produk?.nama ?? '');
    _harga = TextEditingController(
        text: widget.produk == null ? '' : widget.produk!.harga.toString());
  }

  @override
  void dispose() {
    _nama.dispose();
    _harga.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.produk == null ? 'Tambah produk' : 'Ubah produk'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nama,
              decoration: const InputDecoration(labelText: 'Nama produk'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
            ),
            TextFormField(
              controller: _harga,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Harga (Rp)',
                hintText: '50000',
              ),
              validator: (v) {
                final angka = int.tryParse((v ?? '').trim());
                if (angka == null || angka <= 0) {
                  return 'Masukkan harga berupa angka';
                }
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(context, <String, dynamic>{
              'nama': _nama.text.trim(),
              'harga': int.parse(_harga.text.trim()),
            });
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
