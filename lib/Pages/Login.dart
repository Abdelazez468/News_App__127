import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom/Email.dart';
import 'package:flutter_application_1/Custom/Field.dart';
import 'package:flutter_application_1/Custom/Password.dart';
import 'package:flutter_application_1/Pages/NotAppScreen.dart';
import 'package:flutter_application_1/Pages/SignUp.dart';
import 'package:flutter_application_1/Provider/AuthProvider.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  Login({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: Text(
          'Login',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: Container(
          height: 800,
          child: Column(
            children: [
              SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(20),
                child: Image.asset(
                  'lib/imgs/login.png',
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 5),
              Text(
                'Notes App',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),

              Form(
                key: formKey,
                child: Container(
                  width: 300,
                  child: Column(
                    children: [
                      SizedBox(height: 8),
                      EmailField(emailController: emailController),
                      SizedBox(height: 8),
                      PAswordField(passwordController: passwordController),
                      SizedBox(height: 8),

                      ElevatedButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            await authProvider.login(
                              emailController.text,
                              passwordController.text,
                            );

                            if (authProvider.loginModel!.status == true) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    authProvider.loginModel!.message,
                                  ),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Notappscreen(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    authProvider.loginModel!.message,
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          fixedSize: Size(250, 10),
                        ),
                        child: Text(
                          'Login',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account?',
                            style: TextStyle(color: Colors.black),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Signup(),
                                ),
                              );
                            },
                            child: Text(
                              'Sign Up',
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
