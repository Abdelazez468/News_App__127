
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Field extends StatelessWidget {
  const new({
    super.key,
    required this.nameController,
    required this.labelText,
    required this.prefixIcon,
  });

  final TextEditingController nameController;
  final String labelText;
  final Icon prefixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: nameController,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(),
      ),
    );
  }
}
