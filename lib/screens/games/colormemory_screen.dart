import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_game_header.dart';

class ColorMemoryScreen extends StatefulWidget {
  const ColorMemoryScreen({super.key});
  @override
  State<ColorMemoryScreen> createState() => _ColorMemoryScreenState();
}

class _ColorMemoryScreenState extends State<ColorMemoryScreen> {
  int youScore = 0, aiScore = 0, round = 0;
  List<Color> _sequence = [];
  List<Color?> _answer = [];
  bool _showingSeq = true;
  String _msg = '';
  bool _msgOk = true;
  Timer? _hideTimer, _aiTimer;

  final _palette = [
    const Color(0xFFE24B4A),
    const Color(0xFF378ADD),
    const Color(0xFF1D9E75),
    const Color(0xFFEF9F27),
    const Color(0xFF7F77DD),
    const Color(0xFFD4537E),
    const Color(0xFFFAC775),
    const Color(0xFF5DCAA5),
    const Color(0xFFF0997B),
    const Color(0xFF85B7EB),
    const Color(0xFF97C459),
    const Color(0xFFD85A30),
    const Color(0xFFAFA9EC),
    const Color(0xFF9FE1CB),
    const Color(0xFFF5C4B3),
    const Color(0xFFB5D4F4),
  ];

  int get _seqLen => round <= 1
      ? 3
      : round <= 3
          ? 4
          : round <= 5
              ? 5
              : 6;

  @override
  void initState() {
    super.initState();
    _startRound();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _aiTimer?.cancel();
    super.dispose();
  }

  void _startRound() {
    final shuffled = List.of(_palette)..shuffle();
    _sequence = shuffled.take(_seqLen).toList();
    _answer = List.filled(_seqLen, null);
    setState(() {
      _showingSeq = true;
      _msg = '';
    });
    final showTime = 1200 + _seqLen * 400;
    _hideTimer = Timer(Duration(milliseconds: showTime), () {
      setState(() => _showingSeq = false);
      final aiDelay = 1500 + Random().nextInt(2500);
      _aiTimer = Timer(Duration(milliseconds: aiDelay), _aiAnswer);
    });
  }

  void _pick(Color c) {
    if (_showingSeq) return;
    final idx = _answer.indexWhere((a) => a == null);
    if (idx == -1) return;
    setState(() => _answer[idx] = c);
    if (_answer.every((a) => a != null)) _check(true);
  }

  void _aiAnswer() {
    if (_answer.every((a) => a != null)) return;
    _check(false);
  }

  void _check(bool youFirst) {
    _aiTimer?.cancel();
    if (youFirst) {
      final correct =
          _answer.asMap().entries.every((e) => e.value == _sequence[e.key]);
      setState(() {
        if (correct) {
          youScore++;
        } else {
          aiScore++;
        }
        _msg = correct ? 'Mükemmel! Doğru sıra.' : 'Yanlış sıra!';
        _msgOk = correct;
        _showingSeq = true;
      });
    } else {
      setState(() {
        aiScore++;
        _msg = 'AI daha hızlı tamamladı!';
        _msgOk = false;
        _showingSeq = true;
      });
    }
    Timer(const Duration(milliseconds: 1600), () {
      if (round >= 5) {
        Navigator.pushReplacementNamed(context, '/result', arguments: {
          'won': youScore > aiScore,
          'youScore': youScore,
          'oppScore': aiScore
        });
      } else {
        setState(() {
          round++;
          _startRound();
        });
      }
    });
  }

  void _clearLast() {
    final idx = _answer.lastIndexWhere((a) => a != null);
    if (idx != -1) setState(() => _answer[idx] = null);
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
                gameName: 'COLOR MEMORY',
                gameColor: AppColors.red,
                currentRound: round + 1,
                totalRounds: 6,
                youScore: youScore,
                oppScore: aiScore,
                timerProgress: 1.0),
            const SizedBox(height: 20),
            Text(_showingSeq ? 'DİZİYİ EZBERLE!' : 'SIRAYI YENİDEN OLUŞTUR',
                style: GoogleFonts.inter(
                    color: _showingSeq ? AppColors.amber : AppColors.textDim,
                    fontSize: 10,
                    letterSpacing: 1)),
            const SizedBox(height: 12),
            // Sequence dots
            Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _sequence
                    .map((c) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _showingSeq ? c : AppColors.bgCard,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: _showingSeq
                                    ? c.withOpacity(0.5)
                                    : AppColors.border,
                                width: 1),
                          ),
                        ))
                    .toList()),
            const SizedBox(height: 20),
            if (!_showingSeq) ...[
              Text('CEVABINI SEÇ',
                  style: GoogleFonts.inter(
                      color: AppColors.textDim,
                      fontSize: 10,
                      letterSpacing: 1)),
              const SizedBox(height: 10),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                ...List.generate(
                    _seqLen,
                    (i) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: _answer[i] ?? AppColors.bgCard,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _answer[i] != null
                                  ? (_answer[i] as Color)
                                  : AppColors.border,
                              width: _answer[i] != null ? 2 : 1,
                              style: _answer[i] != null
                                  ? BorderStyle.solid
                                  : BorderStyle.solid,
                            ),
                          ),
                        )),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _clearLast,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                        color: AppColors.bgCard,
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: AppColors.border, width: 0.5)),
                    child: const Icon(Icons.backspace_outlined,
                        color: AppColors.textMuted, size: 14),
                  ),
                ),
              ]),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: _palette
                    .map((c) => GestureDetector(
                          onTap: () => _pick(c),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                                color: c,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.transparent, width: 2)),
                          ),
                        ))
                    .toList(),
              ),
            ],
            if (_msg.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(_msg,
                    style: GoogleFonts.inter(
                        color: _msgOk ? AppColors.green : AppColors.red,
                        fontSize: 13,
                        fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center),
              ),
          ]),
        ),
      ),
    );
  }
}
