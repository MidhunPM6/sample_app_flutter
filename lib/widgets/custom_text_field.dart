import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String child;
  final TextEditingController controller;
  CustomTextField({super.key, required this.child, required this.controller});
  @override
  Widget build(BuildContext context) {
    return 
       TextField(
         controller: controller,
         
         decoration: InputDecoration(
           hintText: child,
           border: OutlineInputBorder(),
           contentPadding: EdgeInsets.all(16.0),
         ),
         style: TextStyle(fontSize: 16, color: Colors.blue),
       );
    
  }
}