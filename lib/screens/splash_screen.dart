import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _float;
  late Animation<double> _progress;

  @override
  void initState() {
    super.initState();
    _ctrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _float = Tween(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    _progress = Tween(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    _ctrl.forward();
    _ctrl.addStatusListener((s) {
      if (s == AnimationStatus.completed) {
        Navigator.pushReplacementNamed(context, '/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) {
          final floatOffset = ((_float.value * 2 * 3.14159).toDouble());
          final dy = -6.0 * (0.5 - (floatOffset % 3.14159) / 3.14159).abs();
          return Stack(children: [
            // Arka plan ışıma
            Positioned(
                top: -60,
                left: -60,
                child: _glowCircle(300, const Color(0xFF1D1030), 0.3)),
            Positioned(
                bottom: -40,
                right: -40,
                child: _glowCircle(200, const Color(0xFF1A0A2E), 0.3)),
            // Logo
            Center(
              child: Transform.translate(
                offset: Offset(0, dy),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  _buildLogoIcon(),
                  const SizedBox(height: 20),
                  _buildWordmark(),
                  const SizedBox(height: 6),
                  Text('think fast. win hard.',
                      style: GoogleFonts.inter(
                          color: AppColors.textDim,
                          fontSize: 11,
                          letterSpacing: 2)),
                ]),
              ),
            ),
            // Progress bar altta
            Positioned(
              left: 60,
              right: 60,
              bottom: 80,
              child: Column(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: _progress.value,
                    backgroundColor: AppColors.bgCard,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.purple),
                    minHeight: 2,
                  ),
                ),
                const SizedBox(height: 10),
                Text('v1.0.0',
                    style: GoogleFonts.inter(
                        color: AppColors.textDim,
                        fontSize: 10,
                        letterSpacing: 1)),
              ]),
            ),
          ]);
        },
      ),
    );
  }

  Widget _glowCircle(double size, Color color, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
            colors: [color.withOpacity(opacity), Colors.transparent]),
      ),
    );
  }

  Widget _buildLogoIcon() {
    return SizedBox(
      width: 72,
      height: 72,
      child: Stack(alignment: Alignment.center, children: [
        CustomPaint(size: const Size(72, 72), painter: HexPainter()),
        CustomPaint(size: const Size(28, 36), painter: FlamePainter()),
      ]),
    );
  }

  Widget _buildWordmark() {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.inter(
            fontSize: 32, fontWeight: FontWeight.w500, letterSpacing: -1),
        children: const [
          TextSpan(
              text: 'mind', style: TextStyle(color: AppColors.textPrimary)),
          TextSpan(text: 'fire', style: TextStyle(color: AppColors.purple)),
        ],
      ),
    );
  }
}

class HexPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;
    for (int i = 0; i < 6; i++) {
      final angle = (i * 60 - 90) * 3.14159 / 180;
      final x = cx + r * 0.95 * cos(angle);
      final y = cy + r * 0.95 * sin(angle);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0xFF1D1D2A)
          ..style = PaintingStyle.fill);
    canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0xFF534AB7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5);
  }

  double cos(double a) => _cos(a);
  double sin(double a) => _sin(a);
  double _cos(double a) {
    double x = a % (2 * 3.14159);
    if (x < 0) x += 2 * 3.14159;
    if (x < 3.14159 / 2) return 1 - x * x / 2 + x * x * x * x / 24;
    if (x < 3.14159) {
      double y = 3.14159 - x;
      return -(1 - y * y / 2 + y * y * y * y / 24);
    }
    if (x < 3 * 3.14159 / 2) {
      double y = x - 3.14159;
      return -(1 - y * y / 2 + y * y * y * y / 24);
    }
    double y = 2 * 3.14159 - x;
    return 1 - y * y / 2 + y * y * y * y / 24;
  }

  double _sin(double a) => _cos(a - 3.14159 / 2);

  @override
  bool shouldRepaint(_) => false;
}

class FlamePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Dış alev — mor
    final p1 = Paint()
      ..color = const Color(0xFF7F77DD)
      ..style = PaintingStyle.fill;
    final path1 = Path();
    path1.moveTo(size.width / 2, 2);
    path1.cubicTo(size.width * 0.9, size.height * 0.35, size.width * 0.9,
        size.height * 0.7, size.width / 2, size.height * 0.85);
    path1.cubicTo(size.width * 0.1, size.height * 0.7, size.width * 0.1,
        size.height * 0.35, size.width / 2, 2);
    canvas.drawPath(path1, p1);
    // İç alev — pembe
    final p2 = Paint()
      ..color = const Color(0xFFD4537E)
      ..style = PaintingStyle.fill;
    final path2 = Path();
    path2.moveTo(size.width / 2, size.height * 0.38);
    path2.cubicTo(size.width * 0.78, size.height * 0.55, size.width * 0.78,
        size.height * 0.75, size.width / 2, size.height * 0.82);
    path2.cubicTo(size.width * 0.22, size.height * 0.75, size.width * 0.22,
        size.height * 0.55, size.width / 2, size.height * 0.38);
    canvas.drawPath(path2, p2);
    // Merkez — altın
    final p3 = Paint()
      ..color = const Color(0xFFFAC775)
      ..style = PaintingStyle.fill;
    final path3 = Path();
    path3.moveTo(size.width / 2, size.height * 0.55);
    path3.cubicTo(size.width * 0.65, size.height * 0.63, size.width * 0.65,
        size.height * 0.76, size.width / 2, size.height * 0.79);
    path3.cubicTo(size.width * 0.35, size.height * 0.76, size.width * 0.35,
        size.height * 0.63, size.width / 2, size.height * 0.55);
    canvas.drawPath(path3, p3);
  }

  @override
  bool shouldRepaint(_) => false;
}
