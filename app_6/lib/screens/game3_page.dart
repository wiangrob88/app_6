import 'package:flutter/material.dart';

class Game3Page extends StatelessWidget {
  const Game3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trivia Game')),
      body: const Center(
        child: Text(
          'Trivia Game goes here!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
