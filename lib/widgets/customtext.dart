import 'package:flutter/material.dart';

class Customtextformfield extends StatelessWidget {
  final String label;
  final String hint;
  final IconData customdata;
  final bool obscure;
  final TextEditingController controller;

  Customtextformfield({
    super.key,
    required this.label,
    required this.hint,
    required this.customdata,
    this.obscure = false,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shadowColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF6C4AB6)),
            borderRadius: BorderRadius.circular(15),
          ),

          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF6C4AB6)),
            borderRadius: BorderRadius.circular(15),
          ),

          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF6C4AB6), width: 2),
            borderRadius: BorderRadius.circular(15),
          ),

          hintText: hint,
          labelText: label,
          prefixIcon: Icon(customdata),
        ),

        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Enter ${label}";
          }
          if (label == "userName" && value.length < 3) {
            return "name inscorrect";
          }
          if (label == "Email" && !value.contains("@gmail.com")) {
            return "email inscorrect";
          }
          if (label == "Password" && value.length < 8) {
            return "pass inscorrect";
          }
          return null;
        },
      ),
    );
  }
}
