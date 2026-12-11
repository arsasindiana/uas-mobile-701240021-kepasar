import 'package:flutter/material.dart';

class KeadaanKosong extends StatelessWidget {
  const KeadaanKosong({super.key, required this.pesan, this.ikon = Icons.inbox});

  final String pesan;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 64, color: Colors.grey),
            const SizedBox(height: 12),
            Text(pesan, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class KeadaanGalat extends StatelessWidget {
  const KeadaanGalat({super.key, required this.pesan, required this.onCoba});

  final String pesan;
  final VoidCallback onCoba;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 12),
            Text('Terjadi kesalahan: $pesan', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(onPressed: onCoba, child: const Text('Coba lagi')),
          ],
        ),
      ),
    );
  }
}
