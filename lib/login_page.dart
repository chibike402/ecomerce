import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

void main() => runApp(const LoginApp());

class LoginApp extends StatelessWidget {



  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Login Page')),
        body: LoginForm(),
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  // Controllers to track user input
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Email Input Field
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          // Password Input Field
          TextField(
            controller: _passwordController,
            obscureText: true, // Hides password characters
            decoration: const InputDecoration(
              labelText: 'Password',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 30),
          // Login Button
          ElevatedButton(
            onPressed: () {

              register();
              // print("Email: ${_emailController.text}");
              // print("Password: ${_passwordController.text}");
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  void register()async {

    if(_emailController.text.isEmpty){
      'Enter your email';
    }else if(_passwordController.text.isEmpty){
      'Enter your password';
    }else{
'Enter your email and password';
    }
final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: 'email', password: 'password',);

if(credential != null) {
  await credential.user?.sendEmailVerification();
}
    }
  
  }
