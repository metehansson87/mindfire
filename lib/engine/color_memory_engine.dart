import 'dart:math';

class ColorMemoryEngine {
  static final List<Map<String, dynamic>> _colorPalette = [
    {'hex': '#E24B4A', 'name': 'Kırmızı'},
    {'hex': '#378ADD', 'name': 'Mavi'},
    {'hex': '#1D9E75', 'name': 'Yeşil'},
    {'hex': '#EF9F27', 'name': 'Turuncu'},
    {'hex': '#7F77DD', 'name': 'Mor'},
    {'hex': '#D4537E', 'name': 'Pembe'},
    {'hex': '#FAC775', 'name': 'Sarı'},
    {'hex': '#5DCAA5', 'name': 'Teal'},
    {'hex': '#F0997B', 'name': 'Mercan'},
    {'hex': '#85B7EB', 'name': 'Açık Mavi'},
    {'hex': '#97C459', 'name': 'Açık Yeşil'},
    {'hex': '#D85A30', 'name': 'Kiremit'},
    {'hex': '#AFA9EC', 'name': 'Lila'},
    {'hex': '#9FE1CB', 'name': 'Mint'},
    {'hex': '#F5C4B3', 'name': 'Somon'},
    {'hex': '#B5D4F4', 'name': 'Buz Mavisi'},
  ];

  final Random _rng = Random();

  /// Belirtilen uzunlukta BENZERSIZ renk dizisi üretir
  /// Aynı renk arka arkaya gelmez
  List<String> generateSequence(int length) {
    assert(length <= _colorPalette.length, 'Sequence length cannot exceed palette size');
    final shuffled = List.of(_colorPalette)..shuffle(_rng);
    final sequence = shuffled.take(length).map((c) => c['hex'] as String).toList();
    // Arka arkaya aynı renk kontrolü
    for (int i = 1; i < sequence.length; i++) {
      if (sequence[i] == sequence[i - 1]) {
        // Takas yap
        final swapIdx = (i + 1) % sequence.length;
        final tmp = sequence[i];
        sequence[i] = sequence[swapIdx];
        sequence[swapIdx] = tmp;
      }
    }
    return sequence;
  }

  /// Seviyeye göre dizi uzunluğu
  int sequenceLengthForRound(int round) {
    if (round <= 2) return 3;
    if (round <= 4) return 4;
    if (round <= 6) return 5;
    if (round <= 8) return 6;
    return 7; // round 9+
  }

  /// Palet renkleri (UI için)
  List<String> get palette => _colorPalette.map((c) => c['hex'] as String).toList();

  String colorName(String hex) {
    return _colorPalette.firstWhere(
      (c) => c['hex'] == hex,
      orElse: () => {'name': hex},
    )['name'] as String;
  }
}
