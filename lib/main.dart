import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'main_wrapper.dart'; // File baru untuk navigasi

void main() => runApp(const DreamVaultApp());

class DreamVaultApp extends StatelessWidget {
  const DreamVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DreamVault',
      theme: ThemeData(
        brightness: Brightness.dark, 
        primarySwatch: Colors.cyan,
        scaffoldBackgroundColor: const Color(0xFF0F2027),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/home': (context) => const MainWrapper(), 
      },
    );
  }
}