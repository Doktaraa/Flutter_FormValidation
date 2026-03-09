import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(BookVerseApp());
}

class BookVerseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "BookVerse",

      theme: ThemeData(
        primaryColor: Color(0xFF1B5E20),
        scaffoldBackgroundColor: Color(0xFFE8F5E9),

        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1B5E20),
          elevation: 0,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1B5E20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),

      home: SplashScreen(),
    );
  }
}