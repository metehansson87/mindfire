import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_game_header.dart';

class AnagramScreen extends StatefulWidget {
  const AnagramScreen({super.key});
  @override State<AnagramScreen> createState() => _AnagramScreenState();
}

class _AnagramScreenState extends State<AnagramScreen> {
  final _ctrl = TextEditingController();
  int youScore = 0, aiScore = 0, round = 0;
  double timerProgress = 1.0;
  Timer? _timer, _aiTimer;
  String _status = '';
  bool _statusOk = true;
  String _shuffled = '';

  final _words = ['ARABA','MASA','KALEM','ELMA','KEDI','OKUL','BULUT','KITAP','BAHCE','TAVAN','YEMEK','SABAH','RENK','ISIK','HABER'];
  List<int> _order = [];
  int _wIdx = 0;
  String get _word => _words[_order[_wIdx]];

  @override void initState() { super.initState(); _order = List.generate(_words.length, (i) => i)..shuffle(); _startRound(); }
  @override void dispose() { _timer?.cancel(); _aiTimer?.cancel(); _ctrl.dispose(); super.dispose(); }

  String _shuffle(String w) {
    final chars = w.split('')..shuffle();
    String result = chars.join('');
    int tries = 0;
    while (result == w && tries < 10) { chars.shuffle(); result = chars.join(''); tries++; }
    return result;
  }

  void _startRound() {
    _shuffled = _shuffle(_word);
    _ctrl.clear();
    setState(() { timerProgress = 1.0; _status = ''; });
    _timer?.cancel(); _aiTimer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (t) {
      if (!mounted) { t.cancel(); return; }
      setState(() => timerProgress -= 1 / 120);
      if (timerProgress <= 0) { t.cancel(); _aiWins(); }
    });
    final aiDelay = 3500 + Random().nextInt(5000);
    _aiTimer = Timer(Duration(milliseconds: aiDelay), () { if (timerProgress > 0) _aiWins(); });
  }

  void _shuffleAgain() => setState(() => _shuffled = _shuffle(_word));

  void _submit() {
    final v = _ctrl.text.trim().toUpperCase();
    if (v != _word) { setState(() { _status = 'Yanlış, tekrar dene!'; _statusOk = false; }); _ctrl.clear(); return; }
    _timer?.cancel(); _aiTimer?.cancel();
    setState(() { youScore++; _status = 'Doğru! Sen buldun.'; _statusOk = true; });
    Timer(const Duration(milliseconds: 1200), _next);
  }

  void _aiWins() {
    if (!mounted) return;
    _timer?.cancel(); _aiTimer?.cancel();
    setState(() { aiScore++; _status = 'AI buldu! Cevap: $_word'; _statusOk = false; });
    Timer(const Duration(milliseconds: 1400), _next);
  }

  void _next() {
    if (_wIdx >= _words.length - 1 || round >= 7) {
      Navigator.pushReplacementNamed(context, '/result', arguments: {'won': youScore > aiScore, 'youScore': youScore, 'oppScore': aiScore});
      return;
    }
    _wIdx++; round++;
    _startRound();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            MfGameHeader(gameName: 'ANAGRAM RUSH', gameColor: AppColors.amber, currentRound: round + 1, totalRounds: 8, youScore: youScore, oppScore: aiScore, timerProgress: timerProgress),
            const SizedBox(height: 24),
            Text('HARFLERİ DÜZENLE', style: GoogleFonts.inter(color: AppColors.textDim, fontSize: 10, letterSpacing: 1)),
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: _shuffled.split('').map((c) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: 36, height: 42,
              decoration: BoxDecoration(color: AppColors.bgCardPurple, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.borderPurple, width: 0.5)),
              child: Center(child: Text(c, style: GoogleFonts.inter(color: AppColors.purpleLight, fontSize: 20, fontWeight: FontWeight.w500))),
            )).toList()),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: _shuffleAgain,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(color: AppColors.bgCard, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.border, width: 0.5)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.shuffle, color: AppColors.textMuted, size: 14),
                  const SizedBox(width: 6),
                  Text('Karıştır', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 12)),
                ]),
              ),
            ),
            const SizedBox(height: 20),
            Text('CEVABINI YAZ', style: GoogleFonts.inter(color: AppColors.textDim, fontSize: 10, letterSpacing: 1)),
            const SizedBox(height: 8),
            TextField(
              controller: _ctrl,
              textAlign: TextAlign.center,
              textCapitalization: TextCapitalization.characters,
              style: GoogleFonts.inter(color: AppColors.purple, fontSize: 20, fontWeight: FontWeight.w500, letterSpacing: 4),
              decoration: const InputDecoration(hintText: '_ _ _ _ _'),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: _submit, child: const Text('Gönder')),
            ),
            if (_status.isNotEmpty) Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_status, style: GoogleFonts.inter(color: _statusOk ? AppColors.green : AppColors.red, fontSize: 13, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
            ),
          ]),
        ),
      ),
    );
  }
}
