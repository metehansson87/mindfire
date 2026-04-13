import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/mf_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _userCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  String? _errorMsg;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.arrow_back_ios,
                    color: AppColors.textFaint, size: 16),
                Text('Geri',
                    style: GoogleFonts.inter(
                        color: AppColors.textFaint, fontSize: 12)),
              ]),
            ),
            const SizedBox(height: 28),
            RichText(
                text: TextSpan(
              style:
                  GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w500),
              children: const [
                TextSpan(
                    text: 'Hesap ',
                    style: TextStyle(color: AppColors.textPrimary)),
                TextSpan(
                    text: 'oluştur', style: TextStyle(color: AppColors.purple)),
              ],
            )),
            const SizedBox(height: 6),
            Text("Mindfire'a katıl ve zihin savaşına başla.",
                style: GoogleFonts.inter(
                    color: AppColors.textFaint, fontSize: 12)),
            const SizedBox(height: 28),
            Row(children: [
              Expanded(
                  child: MfSocialButton(
                      label: 'Google ile kayıt',
                      icon: const Icon(Icons.g_mobiledata,
                          color: Color(0xFF4285F4), size: 20),
                      onTap: () {})),
              const SizedBox(width: 8),
              Expanded(
                  child: MfSocialButton(
                      label: 'Apple',
                      icon: const Icon(Icons.apple,
                          color: AppColors.textSecondary, size: 18),
                      onTap: () {})),
            ]),
            const SizedBox(height: 20),
            _divider(),
            const SizedBox(height: 20),
            _label('KULLANICI ADI'),
            const SizedBox(height: 6),
            TextField(
                controller: _userCtrl,
                style: GoogleFonts.inter(
                    color: AppColors.textSecondary, fontSize: 13),
                decoration: const InputDecoration(hintText: 'mindfire_user')),
            const SizedBox(height: 14),
            _label('E-POSTA'),
            const SizedBox(height: 6),
            TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.inter(
                    color: AppColors.textSecondary, fontSize: 13),
                decoration: const InputDecoration(hintText: 'ornek@mail.com')),
            const SizedBox(height: 14),
            _label('ŞİFRE'),
            const SizedBox(height: 6),
            TextField(
                controller: _passCtrl,
                obscureText: true,
                style: GoogleFonts.inter(
                    color: AppColors.textSecondary, fontSize: 13),
                decoration:
                    const InputDecoration(hintText: 'En az 8 karakter')),
            if (_errorMsg != null) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.bgCardRed,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.borderRed, width: 0.5),
                ),
                child: Text(_errorMsg!,
                    style:
                        GoogleFonts.inter(color: AppColors.red, fontSize: 11)),
              ),
            ],
            const SizedBox(height: 20),
            MfButton(
                label: 'Kayıt ol',
                onTap: () {
                  if (_emailCtrl.text.isEmpty) {
                    setState(() => _errorMsg = 'E-posta adresi gerekli.');
                  } else {
                    Navigator.pushReplacementNamed(context, '/home');
                  }
                }),
            const SizedBox(height: 24),
            Center(
                child: GestureDetector(
              onTap: () => Navigator.pushReplacementNamed(context, '/login'),
              child: RichText(
                  text: TextSpan(
                style: GoogleFonts.inter(fontSize: 12),
                children: const [
                  TextSpan(
                      text: 'Zaten hesabın var mı? ',
                      style: TextStyle(color: AppColors.textFaint)),
                  TextSpan(
                      text: 'Giriş yap',
                      style: TextStyle(color: AppColors.purple)),
                ],
              )),
            )),
          ]),
        ),
      ),
    );
  }

  Widget _label(String t) => Text(t,
      style: GoogleFonts.inter(
          color: AppColors.textFaint, fontSize: 11, letterSpacing: 0.3));
  Widget _divider() => Row(children: [
        const Expanded(child: Divider(color: AppColors.bgCard, thickness: 0.5)),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text('veya',
                style:
                    GoogleFonts.inter(color: AppColors.textDim, fontSize: 11))),
        const Expanded(child: Divider(color: AppColors.bgCard, thickness: 0.5)),
      ]);
}
