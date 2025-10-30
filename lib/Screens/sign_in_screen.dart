import 'package:flutter/material.dart';
import 'package:my_planner/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_planner/screens/home_screen.dart';

class SignInScreen extends StatelessWidget {
  final AuthService _authService = AuthService();

  SignInScreen({super.key});

  Future<void> _signIn(BuildContext context) async {
    User? user = await _authService.signInWithGoogle();
    if (user != null) {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      // Display a message or stay on the current screen
      // print('Sign-in failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sign In'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _signIn(context),
          child: Text('Sign In with Google'),
        ),
      ),
    );
  }
}
