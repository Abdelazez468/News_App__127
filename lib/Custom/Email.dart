
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class EmailField extends StatelessWidget {
  const new({
    super.key,
    required this.emailController,
  });

  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: emailController,
      decoration: InputDecoration(
        labelText: 'Email',
        prefixIcon: Icon(Icons.email),
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }

        if(!value.contains("@gmail.com")){
          return 'Please enter a valid email address';
        }
      },
    );
  }
}