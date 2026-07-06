import 'package:flutter/material.dart';

class BubbleSortScreen extends StatelessWidget {
  const BubbleSortScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bubble Sort')),
      body: const Center(
        child: Text(
          'This is the Bubble Sort screen.',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
