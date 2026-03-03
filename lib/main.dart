import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'login_page.dart';
import 'register_page.dart'; // Jika masih merah, pastikan file ini sudah ada di folder lib
import 'home_page.dart';

void main() => runApp(DreamVaultApp());

class DreamVaultApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DreamVault',
      theme: ThemeData(brightness: Brightness.dark, primarySwatch: Colors.cyan),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/home': (context) => HomePage(),
      },
    );
  }
}