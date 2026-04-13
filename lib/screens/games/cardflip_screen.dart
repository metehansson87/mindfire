import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_game_header.dart';

class CardFlipScreen extends StatefulWidget {
  const CardFlipScreen({super.key});
  @override
  State<CardFlipScreen> createState() => _CardFlipScreenState();
}

class _CardFlipScreenState extends State<CardFlipScreen> {
  int youScore = 0, aiScore = 0;
  bool _yourTurn = true;
  List<String> _cards = [];
  List<bool> _open = [];
  Set<int> _matched = {};
  List<int> _selected = [];
  bool _locked = false;
  final Map<int, String> _aiMemory = {};
  Timer? _aiTimer;
  String _turnMsg = 'Senin sıran — iki kart aç';

  final _emojis = ['🍕', '🎸', '🚀', '🌊', '🦁', '🎯', '🍀', '🎪'];

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _aiTimer?.cancel();
    super.dispose();
  }

  void _init() {
    final pairs = [..._emojis, ..._emojis]..shuffle();
    _cards = pairs;
    _open = List.filled(16, false);
    _matched = {};
    _selected = [];
    _locked = false;
    _yourTurn = true;
    _turnMsg = 'Senin sıran — iki kart aç';
  }

  void _tap(int i) {
    if (_locked || !_yourTurn || _matched.contains(i) || _open[i]) return;
    _aiMemory[i] = _cards[i];
    setState(() {
      _open[i] = true;
      _selected.add(i);
    });
    if (_selected.length == 2) {
      _locked = true;
      Timer(const Duration(milliseconds: 700), _check);
    }
  }

  void _check() {
    final a = _selected[0];
    final b = _selected[1];
    if (_cards[a] == _cards[b]) {
      setState(() {
        _matched.add(a);
        _matched.add(b);
        _open[a] = false;
        _open[b] = false;
        if (_yourTurn) {
          youScore++;
        } else {
          aiScore++;
        }
        _selected = [];
        _locked = false;
      });
      if (_matched.length == _cards.length) {
        _end();
        return;
      }
      if (!_yourTurn) Timer(const Duration(milliseconds: 500), _aiMove);
    } else {
      Timer(const Duration(milliseconds: 600), () {
        setState(() {
          _open[a] = false;
          _open[b] = false;
          _selected = [];
          _yourTurn = !_yourTurn;
          _locked = false;
          _turnMsg = _yourTurn ? 'Senin sıran — iki kart aç' : 'AI oynuyor...';
        });
        if (!_yourTurn) Timer(const Duration(milliseconds: 800), _aiMove);
      });
    }
  }

  void _aiMove() {
    if (_matched.length == _cards.length) {
      _end();
      return;
    }
    final avail = List.generate(16, (i) => i)
        .where((i) => !_matched.contains(i) && !_open[i])
        .toList();
    if (avail.length < 2) {
      _end();
      return;
    }
    int first = -1, second = -1;
    final mem =
        _aiMemory.entries.where((e) => !_matched.contains(e.key)).toList();
    for (int i = 0; i < mem.length; i++) {
      for (int j = i + 1; j < mem.length; j++) {
        if (mem[i].value == mem[j].value) {
          first = mem[i].key;
          second = mem[j].key;
          break;
        }
      }
      if (first != -1) break;
    }
    if (first == -1) {
      final unk = avail.where((i) => !_aiMemory.containsKey(i)).toList();
      first = unk.isNotEmpty
          ? unk[Random().nextInt(unk.length)]
          : avail[Random().nextInt(avail.length)];
    }
    _aiMemory[first] = _cards[first];
    setState(() {
      _open[first] = true;
      _selected = [first];
    });
    _aiTimer = Timer(const Duration(milliseconds: 700), () {
      if (second == -1) {
        final rem = avail.where((i) => i != first).toList();
        final unk2 = rem.where((i) => !_aiMemory.containsKey(i)).toList();
        second = unk2.isNotEmpty
            ? unk2[Random().nextInt(unk2.length)]
            : rem[Random().nextInt(rem.length)];
      }
      _aiMemory[second] = _cards[second];
      setState(() {
        _open[second] = true;
        _selected.add(second);
        _locked = true;
      });
      Timer(const Duration(milliseconds: 700), _check);
    });
  }

  void _end() {
    Navigator.pushReplacementNamed(context, '/result', arguments: {
      'won': youScore > aiScore,
      'youScore': youScore,
      'oppScore': aiScore
    });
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
                gameName: 'CARD FLIP',
                gameColor: AppColors.green,
                currentRound: 1,
                totalRounds: 1,
                youScore: youScore,
                oppScore: aiScore,
                timerProgress: 1.0),
            const SizedBox(height: 12),
            Text(_turnMsg,
                style: GoogleFonts.inter(
                    color: AppColors.textFaint, fontSize: 12)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, crossAxisSpacing: 6, mainAxisSpacing: 6),
              itemCount: 16,
              itemBuilder: (_, i) {
                final matched = _matched.contains(i);
                final open = _open[i];
                return GestureDetector(
                  onTap: () => _tap(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: matched
                          ? AppColors.bgCardGreen
                          : open
                              ? AppColors.bgCardPurple
                              : AppColors.bgCard,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: matched
                              ? AppColors.borderGreen
                              : open
                                  ? AppColors.borderPurple
                                  : AppColors.border,
                          width: 0.5),
                    ),
                    child: Center(
                        child: Text(open || matched ? _cards[i] : '',
                            style: const TextStyle(fontSize: 20))),
                  ),
                );
              },
            ),
          ]),
        ),
      ),
    );
  }
}
