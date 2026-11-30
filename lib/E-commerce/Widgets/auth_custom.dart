import 'package:flutter/material.dart';

class AuthCustom extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData prefixIcon;
  final obscure;

  const AuthCustom({
    super.key,
    required this.label,
    required this.controller,
    required this.prefixIcon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "PLS fill data";
          } else if (label == "Name" && value.length < 3) {
            return "Name must be more than 3";
          } else if (label == "Password" && value.length < 8) {
            return "Password must be more than 8";
          } else if (label == "Email" && !value.contains("@gmail.com")) {
            return "Email in valid";
          }
          return null;
        },
        obscureText: obscure,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          labelText: label,
          prefixIcon: Icon(prefixIcon),
        ),
      ),
    );
  }
}
