import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController();
  bool _sent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.arrow_back_ios, color: AppColors.textFaint, size: 16),
                Text('Geri', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 12)),
              ]),
            ),
            const SizedBox(height: 40),
            if (!_sent) ...[
              RichText(text: TextSpan(
                style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w500),
                children: const [
                  TextSpan(text: 'Şifreni ', style: TextStyle(color: AppColors.textPrimary)),
                  TextSpan(text: 'sıfırla', style: TextStyle(color: AppColors.purple)),
                ],
              )),
              const SizedBox(height: 8),
              Text('E-posta adresini gir, sana sıfırlama bağlantısı gönderelim.',
                  style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 12, height: 1.5)),
              const SizedBox(height: 40),
              Center(child: Container(
                width: 72, height: 72,
                decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.borderPurple, width: 0.5),
                ),
                child: const Icon(Icons.email_outlined, color: AppColors.purple, size: 30),
              )),
              const SizedBox(height: 32),
              Text('E-POSTA ADRESİN', style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 11, letterSpacing: 0.3)),
              const SizedBox(height: 6),
              TextField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress,
                  style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
                  decoration: const InputDecoration(hintText: 'ornek@mail.com')),
              const SizedBox(height: 20),
              MfButton(label: 'Bağlantı gönder', onTap: () => setState(() => _sent = true)),
            ] else ...[
              const Spacer(),
              Center(child: Column(children: [
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.borderGreen, width: 0.5),
                  ),
                  child: const Icon(Icons.check, color: AppColors.green, size: 36),
                ),
                const SizedBox(height: 20),
                Text('E-posta gönderildi!',
                    style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Text('Gelen kutunu kontrol et ve şifreni sıfırla.',
                    style: GoogleFonts.inter(color: AppColors.textFaint, fontSize: 13),
                    textAlign: TextAlign.center),
              ])),
              const Spacer(),
              MfButton(label: 'Giriş ekranına dön', onTap: () => Navigator.pushReplacementNamed(context, '/login')),
            ],
            const SizedBox(height: 20),
            if (!_sent) Center(child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: RichText(text: TextSpan(
                style: GoogleFonts.inter(fontSize: 12),
                children: const [
                  TextSpan(text: 'Şifreni hatırladın mı? ', style: TextStyle(color: AppColors.textFaint)),
                  TextSpan(text: 'Giriş yap', style: TextStyle(color: AppColors.purple)),
                ],
              )),
            )),
          ]),
        ),
      ),
    );
  }
}
