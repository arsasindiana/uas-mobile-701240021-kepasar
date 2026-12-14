import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../models/umkm.dart';
import '../providers/umkm_provider.dart';
import '../utils/format.dart';
import '../utils/konstanta.dart';
import '../widgets/foto_umkm.dart';

/// Form tambah (umkm == null) atau ubah (umkm != null).
class FormScreen extends StatefulWidget {
  const FormScreen({super.key, this.umkm});

  final Umkm? umkm;

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nama;
  late final TextEditingController _alamat;
  late final TextEditingController _deskripsi;
  late final TextEditingController _wa;
  late String _kategori;
  late String _daerah;
  late String _foto;
  bool _menyimpan = false;

  bool get _modeUbah => widget.umkm != null;

  @override
  void initState() {
    super.initState();
    final u = widget.umkm;
    _nama = TextEditingController(text: u?.nama ?? '');
    _alamat = TextEditingController(text: u?.alamat ?? '');
    _deskripsi = TextEditingController(text: u?.deskripsi ?? '');
    _wa = TextEditingController(text: u?.whatsapp ?? '');
    _kategori = u?.kategori ?? kKategori.first;
    _daerah = u?.daerah ?? kDaerah.first;
    _foto = u?.foto ?? '';
  }

  @override
  void dispose() {
    _nama.dispose();
    _alamat.dispose();
    _deskripsi.dispose();
    _wa.dispose();
    super.dispose();
  }

  /// Memilih foto dari galeri lalu menyalinnya ke penyimpanan aplikasi.
  Future<void> _pilihFoto() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final picker = ImagePicker();
      final hasil = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
        imageQuality: 85,
      );
      if (hasil == null) return;
      final folder = await getApplicationDocumentsDirectory();
      final namaFile = 'foto_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final salinan = await File(hasil.path).copy('${folder.path}/$namaFile');
      if (!mounted) return;
      setState(() => _foto = salinan.path);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('Gagal memilih foto: $e')),
      );
    }
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _menyimpan = true);

    final provider = context.read<UmkmProvider>();
    final data = Umkm(
      id: widget.umkm?.id,
      nama: _nama.text.trim(),
      kategori: _kategori,
      daerah: _daerah,
      alamat: _alamat.text.trim(),
      deskripsi: _deskripsi.text.trim(),
      whatsapp: normalisasiWa(_wa.text),
      foto: _foto,
      linkBlog: widget.umkm?.linkBlog ?? '',
      favorit: widget.umkm?.favorit ?? false,
    );
    final ok = _modeUbah ? await provider.ubah(data) : await provider.tambah(data);

    if (!mounted) return;
    setState(() => _menyimpan = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? 'Data berhasil disimpan' : 'Gagal menyimpan: ${provider.pesanGalat}',
        ),
      ),
    );
    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kKrem,
      appBar: AppBar(
        title: Text(_modeUbah ? 'Ubah UMKM' : 'Daftar Jadi Mitra'),
        backgroundColor: kHijau,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 180,
                child: FotoUmkm(path: _foto),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pilihFoto,
                    icon: const Icon(Icons.photo_library),
                    label: Text(_foto.isEmpty ? 'Pilih foto' : 'Ganti foto'),
                  ),
                ),
                if (_foto.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Hapus foto',
                    onPressed: () => setState(() => _foto = ''),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nama,
              decoration: const InputDecoration(
                labelText: 'Nama usaha',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final t = v?.trim() ?? '';
                if (t.isEmpty) return 'Nama usaha wajib diisi';
                if (t.length < 3) return 'Minimal 3 karakter';
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _kategori,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: kKategori
                  .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                  .toList(),
              onChanged: (v) => setState(() => _kategori = v ?? _kategori),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _daerah,
              decoration: const InputDecoration(
                labelText: 'Daerah',
                border: OutlineInputBorder(),
              ),
              items: kDaerah
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) => setState(() => _daerah = v ?? _daerah),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _wa,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Nomor WhatsApp',
                hintText: '0812xxxxxxxx',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final n = normalisasiWa(v ?? '');
                if (n.isEmpty) return 'Nomor WhatsApp wajib diisi';
                if (!n.startsWith('62') || n.length < 10 || n.length > 15) {
                  return 'Nomor tidak valid (contoh: 081234567890)';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _alamat,
              decoration: const InputDecoration(
                labelText: 'Alamat',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Alamat wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _deskripsi,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Ceritakan usahamu',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final t = v?.trim() ?? '';
                if (t.isEmpty) return 'Deskripsi wajib diisi';
                if (t.length < 10) return 'Minimal 10 karakter';
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: kKuning,
                foregroundColor: kHijauTua,
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: _menyimpan ? null : _simpan,
              child: _menyimpan
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Kirim'),
            ),
          ],
        ),
      ),
    );
  }
}
