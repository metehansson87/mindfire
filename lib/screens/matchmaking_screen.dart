import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/mf_button.dart';

class MatchmakingScreen extends StatefulWidget {
  const MatchmakingScreen({super.key});
  @override
  State<MatchmakingScreen> createState() => _MatchmakingScreenState();
}

class _MatchmakingScreenState extends State<MatchmakingScreen> with SingleTickerProviderStateMixin {
  bool _isAiMode = false;
  bool _found = false;
  int _difficulty = 1; // 0=easy,1=medium,2=hard
  int _seconds = 0;
  Timer? _timer;
  late AnimationController _pulseCtrl;
  late Animation<double> _pulse;
  int _countdown = 3;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
    _pulse = Tween(begin: 0.8, end: 1.2).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
    _startSearch();
  }

  void _startSearch() {
    _timer?.cancel();
    setState(() { _seconds = 0; _found = false; });
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() => _seconds++);
      if (_seconds >= 8 && !_isAiMode) _onFound();
    });
  }

  void _onFound() {
    _timer?.cancel();
    setState(() => _found = true);
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_countdown <= 0) { t.cancel(); _startGame(); return; }
      setState(() => _countdown--);
    });
  }

  void _startGame() => Navigator.pushReplacementNamed(context, '/game/wordsnap');

  @override
  void dispose() { _timer?.cancel(); _countdownTimer?.cancel(); _pulseCtrl.dispose(); super.dispose(); }

  String get _timeStr { final m = _seconds ~/ 60; final s = _seconds % 60; return '$m:${s.toString().padLeft(2, '0')}'; }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(children: [
            Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.arrow_back_ios, color: AppColors.textFaint, size: 16),
                  Text('Ana Menü', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 12)),
                ]),
              ),
            ]),
            const SizedBox(height: 16),
            // Mode tabs
            if (!_found) Row(children: [
              _modeTab('1v1 Rakip', !_isAiMode, () { setState(() { _isAiMode = false; _found = false; }); _startSearch(); }),
              const SizedBox(width: 8),
              _modeTab('AI ile Oyna', _isAiMode, () { setState(() { _isAiMode = true; _found = false; }); _timer?.cancel(); }),
            ]),
            const SizedBox(height: 24),
            Expanded(child: _isAiMode ? _aiSelector() : (_found ? _foundView() : _searchingView())),
          ]),
        ),
      ),
    );
  }

  Widget _modeTab(String label, bool active, VoidCallback onTap) {
    return Expanded(child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppColors.bgCardPurple : AppColors.bgCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: active ? AppColors.borderPurple : AppColors.border, width: 0.5),
        ),
        child: Center(child: Text(label, style: GoogleFonts.inter(
            color: active ? AppColors.purpleLight : AppColors.textFaint,
            fontSize: 12, fontWeight: active ? FontWeight.w500 : FontWeight.normal))),
      ),
    ));
  }

  Widget _searchingView() {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      AnimatedBuilder(
        animation: _pulse,
        builder: (_, __) => SizedBox(
          width: 130, height: 130,
          child: Stack(alignment: Alignment.center, children: [
            ...[1.2, 0.95, 0.7].asMap().entries.map((e) => AnimatedContainer(
              duration: Duration(milliseconds: 500 + e.key * 200),
              width: 130 * e.value, height: 130 * e.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.purple.withOpacity(0.1 + e.key * 0.1), width: 1),
              ),
            )),
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(color: AppColors.bgCard, shape: BoxShape.circle, border: Border.all(color: AppColors.borderPurple, width: 1.5)),
              child: const Icon(Icons.search, color: AppColors.purple, size: 22),
            ),
          ]),
        ),
      ),
      const SizedBox(height: 28),
      Text('Rakip aranıyor...', style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w500)),
      const SizedBox(height: 8),
      Text('Sana uygun bir rakip bulunuyor.', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 12)),
      const SizedBox(height: 20),
      Text(_timeStr, style: GoogleFonts.inter(color: AppColors.purple, fontSize: 32, fontWeight: FontWeight.w500, fontFeatures: [const FontFeature.tabularFigures()])),
      const SizedBox(height: 8),
      Text('847 oyuncu çevrimiçi', style: GoogleFonts.inter(color: AppColors.textDim, fontSize: 11)),
      const SizedBox(height: 28),
      GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.border, width: 0.5)),
          child: Text('İptal et', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 13)),
        ),
      ),
    ]);
  }

  Widget _foundView() {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppColors.green, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text('RAKİP BULUNDU', style: GoogleFonts.inter(color: AppColors.green, fontSize: 11, letterSpacing: 1)),
      ]),
      const SizedBox(height: 20),
      Row(children: [
        Expanded(child: _playerCard('M', 'Metehan', 'Silver II', '1,240 xp', true)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Container(
            width: 38, height: 38,
            decoration: BoxDecoration(color: AppColors.bg, shape: BoxShape.circle, border: Border.all(color: AppColors.bgCard, width: 0.5)),
            child: Center(child: Text('VS', style: GoogleFonts.inter(color: AppColors.textDim, fontSize: 12, fontWeight: FontWeight.w500))),
          ),
        ),
        Expanded(child: _playerCard('BK', 'BrainKing', 'Gold I', '1,890 xp', false)),
      ]),
      const SizedBox(height: 16),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.bgCard, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border, width: 0.5)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('BU MAÇTA OYNANACAK', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 10, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Wrap(spacing: 5, runSpacing: 5, children: ['WordSnap','NumDuel','Anagram','Card Flip','Target','Color'].asMap().entries.map((e) {
            final active = e.key < 3;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: active ? AppColors.bgCardPurple : AppColors.bgCardDark,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: active ? AppColors.borderPurple : AppColors.border, width: 0.5),
              ),
              child: Text(e.value, style: GoogleFonts.inter(color: active ? AppColors.purpleLight : AppColors.textMuted, fontSize: 10)),
            );
          }).toList()),
        ]),
      ),
      const SizedBox(height: 16),
      MfButton(label: 'Hazırım — Başlat!', onTap: _startGame),
      const SizedBox(height: 10),
      Text('Rakip hazırlanıyor... $_countdown', style: GoogleFonts.inter(color: AppColors.textDim, fontSize: 11)),
    ]);
  }

  Widget _playerCard(String initials, String name, String rank, String xp, bool isYou) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isYou ? AppColors.borderPurple : AppColors.borderPink, width: 0.5),
      ),
      child: Column(children: [
        Container(
          width: 46, height: 46,
          decoration: BoxDecoration(
            color: isYou ? AppColors.bgCardPurple : AppColors.bgCardPink,
            shape: BoxShape.circle,
            border: Border.all(color: isYou ? AppColors.borderPurple : AppColors.borderPink, width: 1.5),
          ),
          child: Center(child: Text(initials, style: GoogleFonts.inter(color: isYou ? AppColors.purpleLight : AppColors.pink, fontSize: 16, fontWeight: FontWeight.w500))),
        ),
        const SizedBox(height: 6),
        Text(name, style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w500)),
        Text(rank, style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 10)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: isYou ? AppColors.bgCardPurple : AppColors.bgCardPink,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: isYou ? AppColors.borderPurple : AppColors.borderPink, width: 0.5),
          ),
          child: Text(xp, style: GoogleFonts.inter(color: isYou ? AppColors.purple : AppColors.pink, fontSize: 9)),
        ),
      ]),
    );
  }

  Widget _aiSelector() {
    final diffs = [
      {'name': 'Easy', 'label': 'Kolay', 'color': AppColors.green, 'bg': AppColors.bgCardGreen, 'border': AppColors.borderGreen, 'bars': 1},
      {'name': 'Medium', 'label': 'Orta', 'color': AppColors.amber, 'bg': AppColors.bgCardAmber, 'border': AppColors.borderAmber, 'bars': 2},
      {'name': 'Hard', 'label': 'Zor', 'color': AppColors.red, 'bg': AppColors.bgCardRed, 'border': AppColors.borderRed, 'bars': 3},
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      RichText(text: TextSpan(style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500), children: const [
        TextSpan(text: 'Zorluk ', style: TextStyle(color: AppColors.textPrimary)),
        TextSpan(text: 'seç', style: TextStyle(color: AppColors.purple)),
      ])),
      const SizedBox(height: 4),
      Text('AI rakibinin seviyesini belirle.', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 12)),
      const SizedBox(height: 20),
      ...diffs.asMap().entries.map((e) {
        final d = e.value; final sel = _difficulty == e.key;
        return GestureDetector(
          onTap: () => setState(() => _difficulty = e.key),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: sel ? (d['bg'] as Color) : AppColors.bgCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: sel ? (d['border'] as Color) : AppColors.border, width: sel ? 1 : 0.5),
            ),
            child: Row(children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: d['bg'] as Color, borderRadius: BorderRadius.circular(10), border: Border.all(color: d['border'] as Color, width: 0.5)),
                child: Icon(e.key == 0 ? Icons.sentiment_satisfied : e.key == 1 ? Icons.bolt : Icons.local_fire_department,
                    color: d['color'] as Color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(d['name'] as String, style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Row(children: List.generate(3, (i) => Container(
                  width: 16, height: 4, margin: const EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(
                    color: i < (d['bars'] as int) ? (d['color'] as Color) : AppColors.border,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ))),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: d['bg'] as Color, borderRadius: BorderRadius.circular(99), border: Border.all(color: d['border'] as Color, width: 0.5)),
                child: Text(d['label'] as String, style: GoogleFonts.inter(color: d['color'] as Color, fontSize: 10)),
              ),
            ]),
          ),
        );
      }),
      const Spacer(),
      MfButton(label: 'Oynamaya Başla', onTap: _startGame),
    ]);
  }
}
