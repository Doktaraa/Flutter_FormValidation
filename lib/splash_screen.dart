import 'package:flutter/material.dart';
import 'register_page.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => RegisterPage(),
        ),
      );

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF2E7D32), // dark green
              Color(0xFF66BB6A), // soft green
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// LOGO
              Container(
                padding: EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 15,
                    )
                  ],
                ),

                child: Icon(
                  Icons.menu_book,
                  size: 70,
                  color: Color(0xFF2E7D32),
                ),
              ),

              SizedBox(height: 25),

              /// APP NAME
              Text(
                "BookVerse",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 10),

              /// TAGLINE
              Text(
                "Discover Your Next Favorite Book",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),

              SizedBox(height: 30),

              /// LOADING INDICATOR
              CircularProgressIndicator(
                color: Colors.white,
              )

            ],
          ),
        ),
      ),
    );
  }
}