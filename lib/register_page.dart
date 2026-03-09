import 'package:flutter/material.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xFFE8F5E9),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24),

            child: Column(
              children: [

                Icon(
                  Icons.menu_book,
                  size: 80,
                  color: Color(0xFF1B5E20),
                ),

                SizedBox(height: 10),

                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 30),

                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Padding(
                    padding: EdgeInsets.all(20),

                    child: Form(
                      key: _formKey,

                      child: Column(
                        children: [

                          TextFormField(
                            controller: nameController,
                            decoration: InputDecoration(
                              labelText: "Full Name",
                              prefixIcon: Icon(Icons.person),
                            ),

                            validator: (value){
                              if(value!.isEmpty){
                                return "Nama tidak boleh kosong";
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 15),

                          TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                              labelText: "Email",
                              prefixIcon: Icon(Icons.email),
                            ),

                            validator: (value){
                              if(value!.isEmpty){
                                return "Email tidak boleh kosong";
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 15),

                          TextFormField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              labelText: "Password",
                              prefixIcon: Icon(Icons.lock),
                            ),

                            validator: (value){
                              if(value!.isEmpty){
                                return "Password tidak boleh kosong";
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 25),

                          SizedBox(
                            width: double.infinity,

                            child: ElevatedButton(
                              onPressed: () {

                                if(_formKey.currentState!.validate()){

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Registrasi Berhasil"),
                                      backgroundColor: Colors.green,
                                    ),
                                  );

                                  Future.delayed(Duration(seconds: 2), () {

                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LoginPage(),
                                      ),
                                    );

                                  });

                                }

                              },

                              child: Text("REGISTER"),
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  "Setelah registrasi, silakan login",
                  style: TextStyle(color: Colors.grey),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}