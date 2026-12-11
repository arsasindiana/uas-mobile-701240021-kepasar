import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/umkm_provider.dart';
import '../utils/konstanta.dart';
import 'favorit_screen.dart';
import 'form_screen.dart';
import 'list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _bukaDaftar(BuildContext context, String kategori) {
    context.read<UmkmProvider>().setKategori(kategori);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ListScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kKrem,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                  20, MediaQuery.of(context).padding.top + 24, 20, 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [kHijauTua, kHijau],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 46,
                    backgroundColor: kKuning,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.storefront, size: 42, color: kHijau),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Kepasar',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Pasar UMKM Jambi dalam Genggaman',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: kKuning,
                      foregroundColor: kHijauTua,
                      minimumSize: const Size.fromHeight(50),
                    ),
                    onPressed: () => _bukaDaftar(context, 'Semua'),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Jelajahi UMKM Jambi'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jelajahi Kategori',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: kHijauTua,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text('Pilih jenis lapak yang kamu cari'),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 600 / 640,
                    children: kKategori.map((k) {
                      return InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _bukaDaftar(context, k),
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
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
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
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const FormScreen()),
                            );
                          },
                          icon: const Icon(Icons.add_business),
                          label: const Text('Jadi Mitra'),
                        ),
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
