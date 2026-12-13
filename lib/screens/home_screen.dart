import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/umkm_provider.dart';
import '../utils/konstanta.dart';
import '../widgets/umkm_card.dart';
import 'favorit_screen.dart';
import 'form_screen.dart';
import 'list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _pencarian = TextEditingController();

  @override
  void dispose() {
    _pencarian.dispose();
    super.dispose();
  }

  void _bukaDaftar({String kategori = 'Semua', String kata = ''}) {
    final provider = context.read<UmkmProvider>();
    provider.setKategori(kategori);
    if (kata.isNotEmpty) provider.cari(kata);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ListScreen(kataAwal: kata)),
    );
  }

  void _cari() {
    final kata = _pencarian.text.trim();
    _pencarian.clear();
    FocusScope.of(context).unfocus();
    _bukaDaftar(kata: kata);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UmkmProvider>();
    final unggulan = provider.semua.take(3).toList();

    return Scaffold(
      backgroundColor: kKrem,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Hero(
              pencarian: _pencarian,
              onCari: _cari,
              onJelajahi: () => _bukaDaftar(),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Judul(
                    'Jelajahi Kategori',
                    'Pilih jenis lapak yang kamu cari',
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    padding: EdgeInsets.zero,
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 600 / 640,
                    children: kKategori.map((k) {
                      return InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _bukaDaftar(kategori: k),
                        child: Image.asset(
                          kGambarKategori[k]!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stack) => Container(
                            color: kKuning.withAlpha(80),
                            alignment: Alignment.center,
                            child: Text(k),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  const _Judul(
                    'UMKM Pilihan',
                    'Contoh usaha lokal yang bergabung di Kepasar',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            if (provider.status == StatusData.memuat)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (unggulan.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('Belum ada UMKM.')),
              )
            else
              ...unggulan.map((u) => UmkmCard(umkm: u)),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextButton(
                onPressed: () => _bukaDaftar(),
                child: const Text('Lihat semua UMKM →'),
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kKuning,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Punya Usaha di Jambi?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: kHijauTua,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Kenalkan usahamu ke lebih banyak pembeli di Kepasar.',
                    style: TextStyle(color: kHijauTua),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: kHijauTua,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const FormScreen()),
                          );
                        },
                        icon: const Icon(Icons.add_business),
                        label: const Text('Gabung Sekarang'),
                      ),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: kHijauTua,
                          side: const BorderSide(color: kHijauTua),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const FavoritScreen()),
                          );
                        },
                        icon: const Icon(Icons.favorite_border),
                        label: const Text('Favorit'),
                      ),
                    ],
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

class _Judul extends StatelessWidget {
  const _Judul(this.judul, this.sub);

  final String judul;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: kHijauTua,
          ),
        ),
        const SizedBox(height: 4),
        Text(sub),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({
    required this.pencarian,
    required this.onCari,
    required this.onJelajahi,
  });

  final TextEditingController pencarian;
  final VoidCallback onCari;
  final VoidCallback onJelajahi;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Lapisan kuning di belakang, sedikit lebih rendah dari hijau.
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          bottom: -14,
          child: ClipPath(
            clipper: _GelombangClipper(),
            child: Container(color: kKuning),
          ),
        ),
        ClipPath(
          clipper: _GelombangClipper(),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 20,
              20,
              72,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [kHijauTua, kHijau],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: kKuning, width: 4),
                  ),
                  child: Image.asset(
                    'assets/images/logo-kepasar.png',
                    height: 90,
                    errorBuilder: (context, error, stack) => const Icon(
                      Icons.storefront,
                      size: 60,
                      color: kHijau,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Temukan UMKM Jambi di Satu Tempat',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Pasar digital yang mempertemukan UMKM Jambi dengan pembeli. '
                  'Jelajahi usaha lokal dan pesan langsung lewat WhatsApp.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 18),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: pencarian,
                          textInputAction: TextInputAction.search,
                          onSubmitted: (_) => onCari(),
                          decoration: const InputDecoration(
                            hintText: 'Cari UMKM, produk, atau kategori...',
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                          ),
                        ),
                      ),
                      Material(
                        color: kKuning,
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: onCari,
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Icon(Icons.search, color: kHijauTua),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: kKuning),
                  onPressed: onJelajahi,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Jelajahi semua UMKM Jambi'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Memotong bagian bawah menjadi garis bergelombang.
class _GelombangClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 34);
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height - 22,
    );
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 46,
      size.width,
      size.height - 16,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
