import 'package:flutter/material.dart';

class CustomAuth extends StatelessWidget {
  final String label;
  final Widget? sufixIcon;
  final IconData prefixIcon;
  final TextEditingController controller;
  final bool obscure;
  final bool isPass;
  const CustomAuth({
    super.key,
    required this.label,
    this.sufixIcon,
    required this.prefixIcon,
    required this.controller,
    this.obscure = false,
    required this.isPass,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "PLS fill data";
        } else if (label == "Name" && value.length < 3) {
          return "Name must be more than 3";
        } else if (label == "Password" && value.length < 8) {
          return "Name must be more than 8";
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
        suffixIcon: sufixIcon,
      ),
    );
  }
}
