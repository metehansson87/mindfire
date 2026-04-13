import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_game_header.dart';

class NumDuelScreen extends StatefulWidget {
  const NumDuelScreen({super.key});
  @override
  State<NumDuelScreen> createState() => _NumDuelScreenState();
}

class _NumDuelScreenState extends State<NumDuelScreen> {
  int youLives = 5, aiLives = 5, round = 0;
  double timerProgress = 1.0;
  Timer? _timer;
  bool _answered = false;
  int? _selectedIdx;
  bool _wasCorrect = false;

  final _questions = [
    {
      'q': '7 × 8 = ?',
      'opts': ['54', '56', '58', '64'],
      'ans': 1
    },
    {
      'q': '√169 = ?',
      'opts': ['11', '12', '13', '14'],
      'ans': 2
    },
    {
      'q': '17 × 4 = ?',
      'opts': ['64', '68', '72', '76'],
      'ans': 1
    },
    {
      'q': '3⁵ = ?',
      'opts': ['81', '243', '125', '216'],
      'ans': 1
    },
    {
      'q': '144 ÷ 12 = ?',
      'opts': ['10', '11', '12', '13'],
      'ans': 2
    },
    {
      'q': '2⁸ = ?',
      'opts': ['128', '256', '512', '64'],
      'ans': 1
    },
    {
      'q': '%15 of 200 = ?',
      'opts': ['25', '30', '35', '40'],
      'ans': 1
    },
    {
      'q': '5! = ?',
      'opts': ['60', '100', '120', '150'],
      'ans': 2
    },
    {
      'q': 'sin 30° = ?',
      'opts': ['0', '0.5', '0.75', '1'],
      'ans': 1
    },
    {
      'q': '(3+5)×2−4=?',
      'opts': ['10', '12', '14', '16'],
      'ans': 1
    },
  ];
  List<int> _order = [];
  int _qIdx = 0;
  Map<String, dynamic> get _q => _questions[_order[_qIdx]];

  @override
  void initState() {
    super.initState();
    _order = List.generate(_questions.length, (i) => i)..shuffle();
    _startQ();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startQ() {
    _answered = false;
    _selectedIdx = null;
    setState(() {
      timerProgress = 1.0;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => timerProgress -= 1 / 60);
      if (timerProgress <= 0) {
        t.cancel();
        if (!_answered) _aiWins();
      }
    });
    // AI delay
    Timer(Duration(milliseconds: 1800 + Random().nextInt(2800)), () {
      if (!_answered && mounted) _aiWins();
    });
  }

  void _pick(int i) {
    if (_answered) return;
    _answered = true;
    _timer?.cancel();
    final correct = i == (_q['ans'] as int);
    setState(() {
      _selectedIdx = i;
      _wasCorrect = correct;
      if (correct) {
        aiLives--;
      } else {
        youLives--;
      }
    });
    Timer(const Duration(milliseconds: 1200), _next);
  }

  void _aiWins() {
    if (_answered) return;
    _answered = true;
    setState(() {
      youLives--;
      _wasCorrect = false;
    });
    Timer(const Duration(milliseconds: 1200), _next);
  }

  void _next() {
    if (youLives <= 0 || aiLives <= 0 || _qIdx >= _questions.length - 1) {
      Navigator.pushReplacementNamed(context, '/result', arguments: {
        'won': aiLives <= 0,
        'youScore': youLives,
        'oppScore': aiLives
      });
      return;
    }
    _qIdx++;
    round++;
    _startQ();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            MfGameHeader(
                gameName: 'NUMDUEL',
                gameColor: AppColors.purpleLight,
                currentRound: round + 1,
                totalRounds: 10,
                youScore: youLives,
                oppScore: aiLives,
                timerProgress: timerProgress,
                youLabel: 'Sen ❤',
                oppLabel: 'AI ❤'),
            const SizedBox(height: 24),
            Text(_q['q'] as String,
                style: GoogleFonts.inter(
                    color: AppColors.textPrimary,
                    fontSize: 30,
                    fontWeight: FontWeight.w500),
                textAlign: TextAlign.center),
            const SizedBox(height: 24),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 2.2,
              children: (_q['opts'] as List).asMap().entries.map((e) {
                Color bg = AppColors.bgCard;
                Color border = AppColors.border;
                Color txt = AppColors.textSecondary;
                if (_answered) {
                  if (e.key == (_q['ans'] as int)) {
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
                            style: GoogleFonts.inter(
                                color: txt,
                                fontSize: 18,
                                fontWeight: FontWeight.w500))),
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
