import 'package:flutter/material.dart';
import 'package:mobile_app/widgets/custom_button.dart';
import 'package:mobile_app/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  
  String name = '';
  String password = '';
  bool isLoggedIn = false;

  var db = [
    {'name': 'Midhun', 'password': '1234'},
  ];

  void _handleLogin() {
    print('Login button pressed');
    setState(() {
      name = nameController.text;
      password = passwordController.text;
    });
    if (name == db[0]['name'] && password == db[0]['password']) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Login successful'),backgroundColor: Colors.green,));
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushReplacementNamed(context, '/home');
      });
      print('Login successful');
      isLoggedIn = true;
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Login failed'),backgroundColor: Colors.red,));
      print('Login failed');
    }
    print('Name: $name, Password: $password');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Authentication App'),
        centerTitle: true,
        backgroundColor: Colors.blue[200],
      ),
      body: Padding(
        padding: const EdgeInsets.all(50.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Login',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 16),
            CustomTextField(
              child: 'Enter your name',
              controller: nameController,
            ),
            SizedBox(height: 16),
            CustomTextField(
              child: 'Enter your Password',
              controller: passwordController,
            ),
            SizedBox(height: 16),
            CustomButton(child: 'Login', onPressed: _handleLogin),
          ],
        ),
      ),
    );
  }
}
