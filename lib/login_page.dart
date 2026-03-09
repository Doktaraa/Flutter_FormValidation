import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void login() {

    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Email dan Password tidak boleh kosong"),
        ),
      );

      return;
    }

    if (_formKey.currentState!.validate()) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(),
        ),
      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: SingleChildScrollView(

          child: Padding(
            padding: EdgeInsets.all(24),

            child: Form(
              key: _formKey,

              child: Column(
                children: [

                  Icon(
                    Icons.menu_book,
                    size: 80,
                    color: Color(0xFF2E7D32),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 30),

                  /// EMAIL
                  TextFormField(
                    controller: emailController,

                    decoration: InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: Icon(Icons.email),
                    ),

                    validator: (value) {

                      if (value == null || value.trim().isEmpty) {
                        return "Email tidak boleh kosong";
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 20),

                  /// PASSWORD
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,

                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: Icon(Icons.lock),
                    ),

                    validator: (value) {

                      if (value == null || value.trim().isEmpty) {
                        return "Password tidak boleh kosong";
                      }

                      if (value.length < 6) {
                        return "Password minimal 6 karakter";
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 30),

                  /// LOGIN BUTTON
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(

                      onPressed: login,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2E7D32),
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: Text(
                        "Login",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}