import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/mf_button.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});
  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scale = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _ctrl.forward();
  }
  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {'won': true, 'youScore': 7, 'oppScore': 4};
    final won = args['won'] as bool? ?? true;
    final youScore = args['youScore'] as int? ?? 7;
    final oppScore = args['oppScore'] as int? ?? 4;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(children: [
            // Win/Lose icon
            ScaleTransition(
              scale: _scale,
              child: Column(children: [
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    color: won ? AppColors.bgCardGreen : AppColors.bgCardRed,
                    shape: BoxShape.circle,
                    border: Border.all(color: won ? AppColors.borderGreen : AppColors.borderRed, width: 1),
                  ),
                  child: Icon(won ? Icons.emoji_events : Icons.close, color: won ? AppColors.green : AppColors.red, size: 44),
                ),
                const SizedBox(height: 16),
                Text(won ? 'Kazandın!' : 'Kaybettin!',
                    style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 28, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(won ? '+120 XP kazandın' : '+20 XP kazandın',
                    style: GoogleFonts.inter(color: won ? AppColors.green : AppColors.textFaint, fontSize: 13)),
              ]),
            ),
            const SizedBox(height: 32),
            // Score
            Row(children: [
              Expanded(child: _scoreCard('Sen', youScore, AppColors.purple, AppColors.bgCardPurple, AppColors.borderPurple)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('VS', style: GoogleFonts.inter(color: AppColors.textDim, fontSize: 14)),
              ),
              Expanded(child: _scoreCard('AI', oppScore, AppColors.pink, AppColors.bgCardPink, AppColors.borderPink)),
            ]),
            const SizedBox(height: 24),
            // Stats
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.bgCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border, width: 0.5)),
              child: Column(children: [
                _statRow('Toplam süre', '2:34'),
                _divider(),
                _statRow('Doğru cevap', '18 / 24'),
                _divider(),
                _statRow('Kazanılan XP', won ? '+120' : '+20'),
                _divider(),
                _statRow('Yeni sıralama', '#139'),
              ]),
            ),
            const Spacer(),
            MfButton(label: 'Tekrar oyna', onTap: () => Navigator.pushReplacementNamed(context, '/matchmaking')),
            const SizedBox(height: 10),
            MfButton(label: 'Ana Menüye dön', outlined: true, onTap: () => Navigator.pushReplacementNamed(context, '/home')),
            const SizedBox(height: 16),
            Center(child: RichText(text: TextSpan(
              style: GoogleFonts.inter(fontSize: 11),
              children: const [
                TextSpan(text: 'mind', style: TextStyle(color: AppColors.textDim)),
                TextSpan(text: 'fire', style: TextStyle(color: AppColors.purple)),
                TextSpan(text: ' · think fast. win hard.', style: TextStyle(color: AppColors.textDim)),
              ],
            ))),
          ]),
        ),
      ),
    );
  }

  Widget _scoreCard(String label, int score, Color color, Color bg, Color border) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14), border: Border.all(color: border, width: 0.5)),
      child: Column(children: [
        Text(label, style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 11)),
        const SizedBox(height: 4),
        Text('$score', style: GoogleFonts.inter(color: color, fontSize: 36, fontWeight: FontWeight.w500)),
      ]),
    );
  }

  Widget _statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 12)),
        Text(value, style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w500)),
      ]),
    );
  }

  Widget _divider() => const Divider(color: AppColors.bgCardDark, thickness: 0.5, height: 0);
}
