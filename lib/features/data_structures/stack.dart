import 'package:flutter/material.dart';

class StackScreen extends StatelessWidget {
  const StackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack')),
      body: const Center(
        child: Text(
          'Welcome to the Stack Screen!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
