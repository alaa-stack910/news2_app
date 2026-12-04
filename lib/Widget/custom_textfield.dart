import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final IconData icon;
    final IconData? icon2;
  final String label;
  final bool obscure;
final TextEditingController controller;
  const new({super.key, required this.controller, required this.icon, this.icon2, required this.label, this.obscure=false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(border: OutlineInputBorder(), hintText: label,
      label: Text(label), prefixIcon: Icon(icon), suffixIcon: Icon(icon2)),
      obscureText: obscure,
      controller: controller,
      validator: (value) {
        if(value==null||value.isEmpty){
          return "This field id required";
        }
        else if(label=="Email"&& !value.contains("@gmail.com")){
          return "Email must contain @gmail.com";
        }
        else if(label=="Name"&& value.length<3){
          return "Name must be 3 or more";
        }
         else if(label=="Password"&& value.length<8){
          return "Password must be 8 or more";
        }
        return null;
      },
    );
  }
}