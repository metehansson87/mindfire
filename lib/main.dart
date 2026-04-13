import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/home_screen.dart';
import 'screens/matchmaking_screen.dart';
import 'screens/games/wordsnap_screen.dart';
import 'screens/games/numduel_screen.dart';
import 'screens/games/anagram_screen.dart';
import 'screens/games/cardflip_screen.dart';
import 'screens/games/targetword_screen.dart';
import 'screens/games/colormemory_screen.dart';
import 'screens/result_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const MindfireApp());
}

class MindfireApp extends StatelessWidget {
  const MindfireApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindfire',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/home': (_) => const HomeScreen(),
        '/matchmaking': (_) => const MatchmakingScreen(),
        '/game/wordsnap': (_) => const WordSnapScreen(),
        '/game/numduel': (_) => const NumDuelScreen(),
        '/game/anagram': (_) => const AnagramScreen(),
        '/game/cardflip': (_) => const CardFlipScreen(),
        '/game/targetword': (_) => const TargetWordScreen(),
        '/game/colormemory': (_) => const ColorMemoryScreen(),
        '/result': (_) => const ResultScreen(),
      },
    );
  }
}
