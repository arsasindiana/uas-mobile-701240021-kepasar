/// Mengubah nomor WhatsApp ke format internasional tanpa tanda plus.
/// Contoh: "0812-3456-7890" menjadi "6281234567890".
String normalisasiWa(String input) {
  final angka = input.replaceAll(RegExp(r'[^0-9]'), '');
  if (angka.startsWith('0')) {
    return '62${angka.substring(1)}';
  }
  return angka;
}
