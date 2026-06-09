import 'package:flutter/material.dart';
import 'ui/screens/splash_screen.dart';
import 'ui/screens/intro_screen.dart';
import 'ui/screens/home_screen.dart';

void main() {
  runApp(const ViaOrbitApp());
}

class ViaOrbitApp extends StatelessWidget {
  const ViaOrbitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ViaOrbit',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A1628),
        colorSchemeSeed: const Color(0xFF00D4FF),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/intro': (context) => const IntroScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
