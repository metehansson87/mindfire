import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class MfGameHeader extends StatelessWidget {
  final String gameName;
  final Color gameColor;
  final int currentRound;
  final int totalRounds;
  final int youScore;
  final int oppScore;
  final double timerProgress;
  final String youLabel;
  final String oppLabel;

  const MfGameHeader({
    super.key,
    required this.gameName,
    required this.gameColor,
    required this.currentRound,
    required this.totalRounds,
    required this.youScore,
    required this.oppScore,
    required this.timerProgress,
    this.youLabel = 'Sen',
    this.oppLabel = 'AI',
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(gameName, style: GoogleFonts.inter(color: gameColor, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
        Text('$currentRound / $totalRounds', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 11)),
      ]),
      const SizedBox(height: 8),
      ClipRRect(
        borderRadius: BorderRadius.circular(99),
        child: LinearProgressIndicator(
          value: timerProgress,
          backgroundColor: AppColors.bgCard,
          valueColor: AlwaysStoppedAnimation<Color>(gameColor),
          minHeight: 4,
        ),
      ),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _scoreCard(youLabel, youScore, AppColors.borderPurple, AppColors.purple, AppColors.bgCardPurple)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text('VS', style: TextStyle(color: AppColors.textDim, fontSize: 12)),
        ),
        Expanded(child: _scoreCard(oppLabel, oppScore, AppColors.borderPink, AppColors.pink, AppColors.bgCardPink)),
      ]),
    ]);
  }

  Widget _scoreCard(String name, int score, Color border, Color numColor, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border, width: 0.5),
      ),
      child: Column(children: [
        Text(name, style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 10)),
        const SizedBox(height: 2),
        Text('$score', style: GoogleFonts.inter(color: numColor, fontSize: 22, fontWeight: FontWeight.w500)),
      ]),
    );
  }
}
