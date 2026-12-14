/// Mengubah nomor WhatsApp ke format internasional tanpa tanda plus.
/// Contoh: "0812-3456-7890" menjadi "6281234567890".
String normalisasiWa(String input) {
  final angka = input.replaceAll(RegExp(r'[^0-9]'), '');
  if (angka.startsWith('0')) {
    return '62${angka.substring(1)}';
  }
  return angka;
}

/// Mengubah angka menjadi format rupiah. Contoh: 100000 menjadi "Rp100.000".
String rupiah(int angka) {
  final s = angka.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) {
      buf.write('.');
    }
    buf.write(s[i]);
  }
  return 'Rp$buf';
}
