import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Logo
            Row(children: [
              const _FlameIcon(size: 22),
              const SizedBox(width: 8),
              RichText(
                  text: TextSpan(
                style: GoogleFonts.inter(
                    fontSize: 20, fontWeight: FontWeight.w500),
                children: const [
                  TextSpan(
                      text: 'mind',
                      style: TextStyle(color: AppColors.textPrimary)),
                  TextSpan(
                      text: 'fire', style: TextStyle(color: AppColors.purple)),
                ],
              )),
            ]),
            const SizedBox(height: 32),
            RichText(
                text: TextSpan(
              style:
                  GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w500),
              children: const [
                TextSpan(
                    text: 'Tekrar ',
                    style: TextStyle(color: AppColors.textPrimary)),
                TextSpan(
                    text: 'hoş geldin',
                    style: TextStyle(color: AppColors.purple)),
              ],
            )),
            const SizedBox(height: 6),
            Text('Hesabına giriş yap ve oynamaya devam et.',
                style: GoogleFonts.inter(
                    color: AppColors.textFaint, fontSize: 12)),
            const SizedBox(height: 28),
            // Social
            Row(children: [
              Expanded(
                  child: MfSocialButton(
                label: 'Google',
                icon: _googleIcon(),
                onTap: () {},
              )),
              const SizedBox(width: 8),
              Expanded(
                  child: MfSocialButton(
                label: 'Apple',
                icon: const Icon(Icons.apple,
                    color: AppColors.textSecondary, size: 18),
                onTap: () {},
              )),
            ]),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),
            _fieldLabel('E-POSTA'),
            const SizedBox(height: 6),
            TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.inter(
                    color: AppColors.textSecondary, fontSize: 13),
                decoration: const InputDecoration(hintText: 'ornek@mail.com')),
            const SizedBox(height: 14),
            _fieldLabel('ŞİFRE'),
            const SizedBox(height: 6),
            TextField(
              controller: _passCtrl,
              obscureText: _obscure,
              style: GoogleFonts.inter(
                  color: AppColors.textSecondary, fontSize: 13),
              decoration: InputDecoration(
                hintText: '••••••••',
                suffixIcon: IconButton(
                  icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility,
                      color: AppColors.textDim, size: 18),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/forgot-password'),
                child: Text('Şifremi unuttum',
                    style: GoogleFonts.inter(
                        color: AppColors.purple, fontSize: 11)),
              ),
            ),
            const SizedBox(height: 20),
            MfButton(
                label: 'Giriş yap',
                onTap: () => Navigator.pushReplacementNamed(context, '/home')),
            const SizedBox(height: 24),
            Center(
                child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/register'),
              child: RichText(
                  text: TextSpan(
                style: GoogleFonts.inter(fontSize: 12),
                children: const [
                  TextSpan(
                      text: 'Hesabın yok mu? ',
                      style: TextStyle(color: AppColors.textFaint)),
                  TextSpan(
                      text: 'Kayıt ol',
                      style: TextStyle(color: AppColors.purple)),
                ],
              )),
            )),
          ]),
        ),
      ),
    );
  }

  Widget _fieldLabel(String t) => Text(t,
      style: GoogleFonts.inter(
          color: AppColors.textFaint, fontSize: 11, letterSpacing: 0.3));

  Widget _divider() => Row(children: [
        const Expanded(child: Divider(color: AppColors.bgCard, thickness: 0.5)),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text('veya e-posta ile',
                style:
                    GoogleFonts.inter(color: AppColors.textDim, fontSize: 11))),
        const Expanded(child: Divider(color: AppColors.bgCard, thickness: 0.5)),
      ]);

  Widget _googleIcon() => SizedBox(
      width: 16, height: 16, child: CustomPaint(painter: _GoogleIconPainter()));
}

class _GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paints = [
      Paint()..color = const Color(0xFF4285F4),
      Paint()..color = const Color(0xFF34A853),
      Paint()..color = const Color(0xFFFBBC05),
      Paint()..color = const Color(0xFFEA4335),
    ];
    canvas.drawCircle(
        Offset(size.width / 2, size.height / 2), size.width / 2, paints[0]);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _FlameIcon extends StatelessWidget {
  final double size;
  const _FlameIcon({required this.size});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: size * 0.7,
        height: size,
        child: CustomPaint(painter: FlamePainter()),
      );
}

class FlamePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()
      ..color = const Color(0xFF7F77DD)
      ..style = PaintingStyle.fill;
    final path1 = Path()
      ..moveTo(size.width / 2, 1)
      ..cubicTo(size.width * 0.9, size.height * 0.35, size.width * 0.9,
          size.height * 0.7, size.width / 2, size.height * 0.85)
      ..cubicTo(size.width * 0.1, size.height * 0.7, size.width * 0.1,
          size.height * 0.35, size.width / 2, 1);
    canvas.drawPath(path1, p1);
    final p2 = Paint()
      ..color = const Color(0xFFD4537E)
      ..style = PaintingStyle.fill;
    final path2 = Path()
      ..moveTo(size.width / 2, size.height * 0.4)
      ..cubicTo(size.width * 0.78, size.height * 0.56, size.width * 0.78,
          size.height * 0.74, size.width / 2, size.height * 0.82)
      ..cubicTo(size.width * 0.22, size.height * 0.74, size.width * 0.22,
          size.height * 0.56, size.width / 2, size.height * 0.4);
    canvas.drawPath(path2, p2);
  }

  @override
  bool shouldRepaint(_) => false;
}
