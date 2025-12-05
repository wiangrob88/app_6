import 'package:flutter/material.dart';

class Game2Page extends StatelessWidget {
  const Game2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Memory Game')),
      body: const Center(
        child: Text(
          'Memory Game goes here!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
