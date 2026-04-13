import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_game_header.dart';

class WordSnapScreen extends StatefulWidget {
  const WordSnapScreen({super.key});
  @override State<WordSnapScreen> createState() => _WordSnapScreenState();
}

class _WordSnapScreenState extends State<WordSnapScreen> {
  final _ctrl = TextEditingController();
  int youScore = 0, aiScore = 0, round = 1;
  double timerProgress = 1.0;
  Timer? _timer, _aiTimer;
  int _timeLeft = 20;
  final Set<String> _used = {};
  String _status = '';
  bool _statusOk = true;
  final List<Map<String,String>> _words = [];

  final _categories = [
    {'name':'Hayvanlar','words':'köpek,kedi,aslan,kaplan,fil,zürafa,maymun,kartal,balina,timsah,penguen,kaplumbağa'},
    {'name':'Meyveler','words':'elma,armut,muz,portakal,kiraz,üzüm,çilek,karpuz,kavun,şeftali,nar,kivi'},
    {'name':'Ülkeler','words':'türkiye,almanya,fransa,italya,japonya,brezilya,hollanda,ispanya,kanada,avustralya'},
    {'name':'Renkler','words':'kırmızı,mavi,sarı,yeşil,mor,turuncu,pembe,beyaz,siyah,gri,kahverengi,lacivert'},
    {'name':'Spor','words':'futbol,basketbol,tenis,yüzme,voleybol,bisiklet,golf,boks,atletizm,güreş'},
  ];
  int _catIdx = 0;
  Map<String,dynamic> get _cat => _categories[_catIdx];
  List<String> get _validWords => (_cat['words'] as String).split(',');

  @override void initState() { super.initState(); _startRound(); }
  @override void dispose() { _timer?.cancel(); _aiTimer?.cancel(); _ctrl.dispose(); super.dispose(); }

  void _startRound() {
    _used.clear(); _words.clear(); _timeLeft = 20;
    setState(() { timerProgress = 1.0; _status = ''; });
    _timer?.cancel(); _aiTimer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) { t.cancel(); return; }
      setState(() { _timeLeft--; timerProgress = _timeLeft / 20; });
      if (_timeLeft <= 0) { t.cancel(); _endRound(); }
    });
    _scheduleAi();
  }

  void _scheduleAi() {
    _aiTimer = Timer(Duration(milliseconds: 2000 + Random().nextInt(3000)), () {
      if (!mounted) return;
      final remaining = _validWords.where((w) => !_used.contains(w)).toList();
      if (remaining.isNotEmpty) {
        final w = remaining[Random().nextInt(remaining.length)];
        setState(() { _used.add(w); aiScore++; _words.add({'word':w,'who':'ai'}); });
      }
      if (_timeLeft > 0) _scheduleAi();
    });
  }

  void _submit() {
    final v = _ctrl.text.trim().toLowerCase();
    _ctrl.clear();
    if (v.isEmpty) return;
    if (_used.contains(v)) { setState(() { _status = '"$v" zaten söylendi!'; _statusOk = false; }); return; }
    if (!_validWords.contains(v)) { setState(() { _status = '"$v" bu kategoride değil.'; _statusOk = false; }); return; }
    setState(() { _used.add(v); youScore++; _words.add({'word':v,'who':'you'}); _status = 'Doğru!'; _statusOk = true; });
  }

  void _endRound() {
    if (round >= 5) { Navigator.pushReplacementNamed(context, '/result', arguments: {'won': youScore > aiScore, 'youScore': youScore, 'oppScore': aiScore}); return; }
    setState(() { round++; _catIdx = (_catIdx + 1) % _categories.length; });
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
            MfGameHeader(gameName: 'WORDSNAP', gameColor: AppColors.purple, currentRound: round, totalRounds: 5, youScore: youScore, oppScore: aiScore, timerProgress: timerProgress),
            const SizedBox(height: 20),
            Text('KATEGORİ', style: GoogleFonts.inter(color: AppColors.textDim, fontSize: 10, letterSpacing: 1)),
            const SizedBox(height: 4),
            Text(_cat['name'] as String, style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.w500)),
            const SizedBox(height: 14),
            Expanded(
              child: Wrap(spacing: 5, runSpacing: 5, children: _words.map((w) {
                final isYou = w['who'] == 'you';
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: isYou ? AppColors.bgCardPurple : AppColors.bgCardPink,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: isYou ? AppColors.borderPurple : AppColors.borderPink, width: 0.5),
                  ),
                  child: Text(w['word']!, style: GoogleFonts.inter(color: isYou ? AppColors.purpleLight : AppColors.pink, fontSize: 11)),
                );
              }).toList()),
            ),
            Row(children: [
              Expanded(child: TextField(
                controller: _ctrl,
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
                decoration: const InputDecoration(hintText: 'Bir kelime yaz...'),
                onSubmitted: (_) => _submit(),
              )),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _submit,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.send, color: Colors.white, size: 18),
                ),
              ),
            ]),
            if (_status.isNotEmpty) Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_status, style: GoogleFonts.inter(color: _statusOk ? AppColors.green : AppColors.red, fontSize: 12, fontWeight: FontWeight.w500)),
            ),
            const SizedBox(height: 8),
          ]),
        ),
      ),
    );
  }
}
