class NumDuelQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const NumDuelQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

final List<NumDuelQuestion> numDuelQuestions = [
  // ARİTMETİK
  const NumDuelQuestion(
      question: '7 × 8 = ?',
      options: ['54', '56', '58', '64'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '15 + 28 = ?',
      options: ['41', '43', '44', '42'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '144 ÷ 12 = ?',
      options: ['10', '11', '12', '13'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '9² = ?', options: ['72', '81', '90', '99'], correctIndex: 1),
  const NumDuelQuestion(
      question: '√169 = ?', options: ['11', '12', '13', '14'], correctIndex: 2),
  const NumDuelQuestion(
      question: '3⁵ = ?',
      options: ['81', '243', '125', '216'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '17 × 4 = ?',
      options: ['64', '68', '72', '76'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '%20 of 350 = ?',
      options: ['60', '65', '70', '75'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '5! = ?',
      options: ['60', '100', '120', '150'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '2⁸ = ?',
      options: ['128', '256', '512', '64'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '√256 = ?', options: ['14', '15', '16', '17'], correctIndex: 2),
  const NumDuelQuestion(
      question: '99 × 99 = ?',
      options: ['9801', '9901', '9701', '9601'],
      correctIndex: 0),
  const NumDuelQuestion(
      question: '1000 ÷ 8 = ?',
      options: ['115', '120', '125', '130'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '3/4 + 1/2 = ?',
      options: ['1', '5/4', '4/3', '7/4'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '0.1 × 0.1 = ?',
      options: ['0.1', '0.01', '0.001', '1'],
      correctIndex: 1),
  // MANTIK
  const NumDuelQuestion(
      question: 'Asal sayı hangisi?',
      options: ['51', '57', '59', '63'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '2, 4, 8, 16, __?',
      options: ['24', '28', '32', '36'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '1, 1, 2, 3, 5, 8, __?',
      options: ['11', '12', '13', '14'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'En büyük 4 basamaklı sayı?',
      options: ['9000', '9990', '9999', '9998'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Tek sayı hangisi?',
      options: ['48', '72', '91', '64'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '3, 9, 27, 81, __?',
      options: ['162', '243', '324', '405'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: 'Kaç dakika = 3 saat?',
      options: ['150', '170', '180', '190'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '1 km = kaç metre?',
      options: ['100', '500', '1000', '10000'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Bir yılda kaç hafta var?',
      options: ['48', '50', '52', '54'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '24 saatte kaç dakika?',
      options: ['1240', '1380', '1440', '1520'],
      correctIndex: 2),
  // YÜZDE & KESİR
  const NumDuelQuestion(
      question: '%15 of 200 = ?',
      options: ['25', '30', '35', '40'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '1/3 + 1/6 = ?',
      options: ['1/2', '1/3', '2/9', '2/3'],
      correctIndex: 0),
  const NumDuelQuestion(
      question: '75% of 80 = ?',
      options: ['55', '60', '65', '70'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '0.75 = kaç/4?',
      options: ['1', '2', '3', '4'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '%50 of 150 = ?',
      options: ['65', '70', '75', '80'],
      correctIndex: 2),
  // GEOMETRİ
  const NumDuelQuestion(
      question: 'Karenin alanı: kenar=7',
      options: ['42', '47', '49', '56'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Dairenin alanı r=5 (π≈3)',
      options: ['65', '70', '75', '80'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Üçgenin iç açıları toplamı?',
      options: ['90', '120', '180', '360'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Çemberin çevresi r=7 (π≈3)',
      options: ['38', '40', '42', '44'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Bir küpün yüzey alanı: kenar=3',
      options: ['27', '36', '54', '72'],
      correctIndex: 2),
  // KUVVET & KÖK
  const NumDuelQuestion(
      question: '4³ = ?', options: ['48', '54', '60', '64'], correctIndex: 3),
  const NumDuelQuestion(
      question: '√625 = ?', options: ['20', '22', '25', '28'], correctIndex: 2),
  const NumDuelQuestion(
      question: '2¹⁰ = ?',
      options: ['512', '1024', '2048', '4096'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '(-3)² = ?', options: ['-9', '6', '9', '12'], correctIndex: 2),
  const NumDuelQuestion(
      question: '∛27 = ?', options: ['2', '3', '4', '5'], correctIndex: 1),
  // GÜNLÜK YAŞAM MATEMATİĞİ
  const NumDuelQuestion(
      question: '3 ürün 45 TL → 1 ürün?',
      options: ['12', '13', '15', '18'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '5 kişi 200 TL → kişi başı?',
      options: ['30', '35', '40', '45'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '120 km/h → 2 saatte kaç km?',
      options: ['200', '220', '240', '260'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '%10 indirim → 300 TL ürün?',
      options: ['250', '260', '270', '280'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '7 günde 42 km → günde?',
      options: ['4', '5', '6', '7'],
      correctIndex: 2),
  // BÜYÜK SAYILAR
  const NumDuelQuestion(
      question: '1 milyon = kaç bin?',
      options: ['10', '100', '1000', '10000'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '1 milyar = kaç milyon?',
      options: ['10', '100', '1000', '10000'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Bir asır kaç yıldır?',
      options: ['10', '50', '100', '1000'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'Düzine kaç eder?',
      options: ['10', '11', '12', '13'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '1 gross = kaç düzine?',
      options: ['10', '11', '12', '13'],
      correctIndex: 2),
  // İSTATİSTİK
  const NumDuelQuestion(
      question: '2,4,6,8,10 → ortalama?',
      options: ['4', '5', '6', '7'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '3,7,7,9 → mod (en çok)?',
      options: ['3', '7', '8', '9'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '1,3,5,7,9 → medyan?',
      options: ['3', '4', '5', '6'],
      correctIndex: 2),
  // CEBİR
  const NumDuelQuestion(
      question: 'x + 5 = 12 → x = ?',
      options: ['5', '6', '7', '8'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '2x = 18 → x = ?',
      options: ['6', '7', '8', '9'],
      correctIndex: 3),
  const NumDuelQuestion(
      question: 'x² = 49 → x = ?',
      options: ['5', '6', '7', '8'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '3x - 4 = 11 → x = ?',
      options: ['3', '4', '5', '6'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '(x+2)(x-2) = ? (x=5)',
      options: ['20', '21', '22', '23'],
      correctIndex: 1),
  // ROMAN RAKAMLARI
  const NumDuelQuestion(
      question: 'XIV = ?', options: ['13', '14', '15', '16'], correctIndex: 1),
  const NumDuelQuestion(
      question: 'XL = ?', options: ['40', '50', '60', '70'], correctIndex: 0),
  const NumDuelQuestion(
      question: 'CM = ?',
      options: ['800', '850', '900', '950'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'XLII = ?', options: ['40', '41', '42', '43'], correctIndex: 2),
  // SAYI SİSTEMLERİ
  const NumDuelQuestion(
      question: '1010 (ikili) = ? (onluk)',
      options: ['8', '9', '10', '11'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '0xFF = ? (onluk)',
      options: ['200', '240', '255', '256'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '8 (onluk) = ? (ikili)',
      options: ['0100', '1000', '1010', '1100'],
      correctIndex: 1),
  // MESAFE & DÖNÜŞÜM
  const NumDuelQuestion(
      question: '1 mil = kaç km (yaklaşık)?',
      options: ['1.2', '1.4', '1.6', '1.8'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '1 inç = kaç cm (yaklaşık)?',
      options: ['2.14', '2.34', '2.54', '2.74'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '1 libre = kaç gram (yaklaşık)?',
      options: ['350', '400', '454', '500'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '100°F = kaç °C (yaklaşık)?',
      options: ['34', '36', '38', '40'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '1 litre = kaç ml?',
      options: ['100', '500', '1000', '2000'],
      correctIndex: 2),
  // ÖZEL SAYILAR
  const NumDuelQuestion(
      question: 'Pi sayısı ≈ ?',
      options: ['3.14', '3.16', '3.18', '3.20'],
      correctIndex: 0),
  const NumDuelQuestion(
      question: 'Altın oran ≈ ?',
      options: ['1.414', '1.618', '1.732', '1.848'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '√2 ≈ ?',
      options: ['1.414', '1.618', '1.732', '1.848'],
      correctIndex: 0),
  const NumDuelQuestion(
      question: '√3 ≈ ?',
      options: ['1.414', '1.618', '1.732', '1.848'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: 'e (Euler) ≈ ?',
      options: ['2.518', '2.618', '2.718', '2.818'],
      correctIndex: 2),
  // BÖLÜNEBILME KURALLARI
  const NumDuelQuestion(
      question: '9\'a bölünür mü: 729?',
      options: ['Hayır', 'Evet', 'Bilinmiyor', 'Bazen'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '3\'e bölünür mü: 124?',
      options: ['Evet', 'Hayır', 'Bazen', 'Bilinmiyor'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '7\'ye bölünür mü: 91?',
      options: ['Hayır', 'Bazen', 'Evet', 'Bilinmiyor'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '11\'e bölünür mü: 121?',
      options: ['Evet', 'Hayır', 'Bazen', 'Bilinmiyor'],
      correctIndex: 0),
  const NumDuelQuestion(
      question: '4\'e bölünür mü: 316?',
      options: ['Hayır', 'Evet', 'Bazen', 'Bilinmiyor'],
      correctIndex: 1),
  // SAYMA
  const NumDuelQuestion(
      question: '1\'den 100\'e kadar kaç asal sayı var?',
      options: ['20', '25', '30', '35'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '1\'den 50\'ye kadar kaç çift sayı?',
      options: ['20', '22', '24', '25'],
      correctIndex: 3),
  const NumDuelQuestion(
      question: '10\'a kadar rakamların toplamı?',
      options: ['45', '50', '55', '60'],
      correctIndex: 0),
  const NumDuelQuestion(
      question: '1\'den 10\'a kadar asal sayı kaç tane?',
      options: ['3', '4', '5', '6'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '100\'den küçük mükemmel sayı kaç tane?',
      options: ['1', '2', '3', '4'],
      correctIndex: 1),
  // TRIGONOMETRI (temel)
  const NumDuelQuestion(
      question: 'sin 30° = ?',
      options: ['0', '0.5', '0.75', '1'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: 'cos 60° = ?',
      options: ['0', '0.5', '0.75', '1'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: 'tan 45° = ?',
      options: ['0', '0.5', '0.75', '1'],
      correctIndex: 3),
  const NumDuelQuestion(
      question: 'sin 90° = ?',
      options: ['0', '0.5', '0.75', '1'],
      correctIndex: 3),
  const NumDuelQuestion(
      question: 'cos 0° = ?',
      options: ['0', '0.5', '0.75', '1'],
      correctIndex: 3),
  // KARMAŞIK
  const NumDuelQuestion(
      question: '(3 + 5) × 2 - 4 = ?',
      options: ['10', '12', '14', '16'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '100 - 4 × 5 + 2 = ?',
      options: ['78', '80', '82', '84'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '2³ + 3² = ?',
      options: ['15', '17', '19', '21'],
      correctIndex: 1),
  const NumDuelQuestion(
      question: '(10 - 3)² = ?',
      options: ['40', '45', '49', '56'],
      correctIndex: 2),
  const NumDuelQuestion(
      question: '4! ÷ 2! = ?',
      options: ['6', '8', '10', '12'],
      correctIndex: 3),
];
