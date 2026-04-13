import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/mf_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pc = PageController();
  int _page = 0;

  final List<_OBPage> _pages = [
    const _OBPage(
      title: '6 farklı ',
      titleHighlight: 'mini oyun',
      body:
          'Kelimeden matematiğe, hafızadan reflekse — her turda farklı bir zihin savaşı seni bekliyor.',
      illustrationIndex: 0,
    ),
    const _OBPage(
      title: 'Gerçek ',
      titleHighlight: 'rakiplere karşı',
      body:
          'Online multiplayer veya AI ile oyna. 3 zorluk seviyesi — Easy, Medium, Hard.',
      illustrationIndex: 1,
    ),
    const _OBPage(
      title: 'Tırman, ',
      titleHighlight: 'efsaneleş',
      body:
          'Her galibiyette XP kazan, sıralamada yüksel. Haftalık turnuvalar, özel rozetler.',
      illustrationIndex: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(children: [
          // Skip
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 12, right: 24),
              child: GestureDetector(
                onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                child: Text('skip',
                    style: GoogleFonts.inter(
                        color: AppColors.textDim, fontSize: 12)),
              ),
            ),
          ),
          // Pages
          Expanded(
            child: PageView.builder(
              controller: _pc,
              itemCount: _pages.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (_, i) => _buildPage(_pages[i]),
            ),
          ),
          // Dots
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (i) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _page ? 20 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == _page ? AppColors.purple : AppColors.bgCard,
                    borderRadius: BorderRadius.circular(99),
                  ),
                );
              })),
          const SizedBox(height: 24),
          // Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(children: [
              MfButton(
                label: _page == 2 ? 'Hemen başla' : 'Devam et',
                onTap: () {
                  if (_page < 2) {
                    _pc.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut);
                  } else {
                    Navigator.pushReplacementNamed(context, '/login');
                  }
                },
              ),
              if (_page == 2) ...[
                const SizedBox(height: 10),
                MfButton(
                  label: 'Hesabım var, giriş yap',
                  outlined: true,
                  onTap: () =>
                      Navigator.pushReplacementNamed(context, '/login'),
                ),
              ],
            ]),
          ),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _buildPage(_OBPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(children: [
        const SizedBox(height: 16),
        Expanded(child: _OnboardingIllustration(index: page.illustrationIndex)),
        const SizedBox(height: 24),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w500),
            children: [
              TextSpan(
                  text: page.title,
                  style: const TextStyle(color: AppColors.textPrimary)),
              TextSpan(
                  text: page.titleHighlight,
                  style: const TextStyle(color: AppColors.purple)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(page.body,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
                color: AppColors.textFaint, fontSize: 13, height: 1.6)),
        const SizedBox(height: 32),
      ]),
    );
  }
}

class _OBPage {
  final String title, titleHighlight, body;
  final int illustrationIndex;
  const _OBPage(
      {required this.title,
      required this.titleHighlight,
      required this.body,
      required this.illustrationIndex});
}

class _OnboardingIllustration extends StatelessWidget {
  final int index;
  const _OnboardingIllustration({required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Center(
        child: Text(
          index == 0
              ? '🧩'
              : index == 1
                  ? '⚔️'
                  : '🏆',
          style: const TextStyle(fontSize: 64),
        ),
      ),
    );
  }
}
