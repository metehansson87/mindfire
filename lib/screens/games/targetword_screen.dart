import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_game_header.dart';

class TargetWordScreen extends StatefulWidget {
  const TargetWordScreen({super.key});
  @override
  State<TargetWordScreen> createState() => _TargetWordScreenState();
}

class _TargetWordScreenState extends State<TargetWordScreen> {
  int youScore = 0, aiScore = 0, round = 0;
  int _hintIdx = 0;
  bool _answered = false;
  int? _selectedIdx;
  Timer? _aiTimer;
  double timerProgress = 1.0;
  Timer? _timerBar;

  final _questions = [
    {
      'answer': 'Güneş',
      'hints': [
        'Güneş sistemimizin merkezidir',
        'Işık ve ısı kaynağımızdır',
        'Sabah doğudan yükselir'
      ],
      'opts': ['Ay', 'Jüpiter', 'Güneş', 'Merkür']
    },
    {
      'answer': 'Elmas',
      'hints': [
        'En sert doğal maddedir',
        'Karbondan oluşur',
        'Mücevher olarak kullanılır'
      ],
      'opts': ['Altın', 'Gümüş', 'Elmas', 'Yakut']
    },
    {
      'answer': 'Amazon',
      'hints': [
        'Güney Amerika\'da bir nehirdir',
        'Tropikal ormanlardan akar',
        'Dünyanın en büyük nehrdir'
      ],
      'opts': ['Nil', 'Amazon', 'Mississippi', 'Ganj']
    },
    {
      'answer': 'Mozart',
      'hints': [
        'Avusturyalı besteciydi',
        '5 yaşında beste yaptı',
        '40. Senfoni ünlüdür'
      ],
      'opts': ['Beethoven', 'Bach', 'Mozart', 'Chopin']
    },
    {
      'answer': 'Olimpiyat',
      'hints': [
        '4 yılda bir düzenlenir',
        'İlk kez Yunanistan\'da başladı',
        'Beş halka sembolü var'
      ],
      'opts': [
        'Dünya Kupası',
        'Olimpiyat',
        'Avrupa Şampiyonası',
        'Commonwealth'
      ]
    },
    {
      'answer': 'DNA',
      'hints': [
        'Genetik bilgiyi taşır',
        'Çift sarmal yapısı',
        'Her canlıda bulunur'
      ],
      'opts': ['RNA', 'Protein', 'DNA', 'Enzim']
    },
  ];
  List<int> _order = [];
  int _qIdx = 0;
  Map<String, dynamic> get _q => _questions[_order[_qIdx]];
  int get _pts => 3 - _hintIdx;

  @override
  void initState() {
    super.initState();
    _order = List.generate(_questions.length, (i) => i)..shuffle();
    _startQ();
  }

  @override
  void dispose() {
    _aiTimer?.cancel();
    _timerBar?.cancel();
    super.dispose();
  }

  void _startQ() {
    _hintIdx = 0;
    _answered = false;
    _selectedIdx = null;
    setState(() => timerProgress = 1.0);
    _timerBar?.cancel();
    _timerBar = Timer.periodic(const Duration(milliseconds: 100), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => timerProgress -= 1 / 150);
      if (timerProgress <= 0) {
        t.cancel();
        if (!_answered) _aiWins();
      }
    });
    final aiDelay = 3000 + Random().nextInt(4000);
    _aiTimer = Timer(Duration(milliseconds: aiDelay), () {
      if (!_answered) _aiWins();
    });
  }

  void _pick(int i) {
    if (_answered) return;
    _answered = true;
    _timerBar?.cancel();
    _aiTimer?.cancel();
    final correct = (_q['opts'] as List)[i] == _q['answer'];
    setState(() {
      _selectedIdx = i;
      if (correct) {
        youScore += _pts;
      } else {
        aiScore += _pts;
      }
    });
    Timer(const Duration(milliseconds: 1400), _next);
  }

  void _aiWins() {
    if (_answered || !mounted) return;
    _answered = true;
    _timerBar?.cancel();
    setState(() => aiScore += _pts);
    Timer(const Duration(milliseconds: 1400), _next);
  }

  void _nextHint() {
    if (_hintIdx < 2) setState(() => _hintIdx++);
  }

  void _next() {
    if (_qIdx >= _questions.length - 1 || round >= 5) {
      Navigator.pushReplacementNamed(context, '/result', arguments: {
        'won': youScore > aiScore,
        'youScore': youScore,
        'oppScore': aiScore
      });
      return;
    }
    _qIdx++;
    round++;
    _startQ();
  }

  @override
  Widget build(BuildContext context) {
    final opts = _q['opts'] as List;
    final hints = _q['hints'] as List;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            MfGameHeader(
                gameName: 'TARGET WORD',
                gameColor: AppColors.pink,
                currentRound: round + 1,
                totalRounds: 6,
                youScore: youScore,
                oppScore: aiScore,
                timerProgress: timerProgress),
            const SizedBox(height: 12),
            Text('+$_pts puan — İpucu ${_hintIdx + 1}',
                style: GoogleFonts.inter(color: AppColors.amber, fontSize: 11)),
            const SizedBox(height: 8),
            Text('İPUCU',
                style: GoogleFonts.inter(
                    color: AppColors.textDim, fontSize: 10, letterSpacing: 1)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderPink, width: 0.5)),
              child: Text(hints[_hintIdx] as String,
                  style: GoogleFonts.inter(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center),
            ),
            if (_hintIdx < 2 && !_answered)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: GestureDetector(
                  onTap: _nextHint,
                  child: Text('Sonraki ipucu →',
                      style: GoogleFonts.inter(
                          color: AppColors.pink, fontSize: 12)),
                ),
              ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 2.4,
              children: opts.asMap().entries.map((e) {
                Color bg = AppColors.bgCard;
                Color border = AppColors.border;
                Color txt = AppColors.textSecondary;
                if (_answered) {
                  if (opts[e.key] == _q['answer']) {
                    bg = AppColors.bgCardGreen;
                    border = AppColors.borderGreen;
                    txt = AppColors.green;
                  } else if (e.key == _selectedIdx) {
                    bg = AppColors.bgCardRed;
                    border = AppColors.borderRed;
                    txt = AppColors.red;
                  }
                }
                return GestureDetector(
                  onTap: () => _pick(e.key),
                  child: Container(
                    decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: border, width: 0.5)),
                    child: Center(
                        child: Text(e.value as String,
                            style:
                                GoogleFonts.inter(color: txt, fontSize: 14))),
                  ),
                );
              }).toList(),
            ),
          ]),
        ),
      ),
    );
  }
}
