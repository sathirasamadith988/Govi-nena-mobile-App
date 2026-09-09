import 'package:flutter/material.dart';

class AuthPlaceholderScreen extends StatelessWidget {
  const AuthPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auth')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Auth module scaffolded.\nReady for login/signup API integration.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
