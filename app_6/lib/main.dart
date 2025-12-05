import 'package:flutter/material.dart';
import 'screens/menu_page.dart';
import 'screens/game1_page.dart';
import 'screens/game2_page.dart';
import 'screens/game3_page.dart';

void main() {
  runApp(const MyGameApp());
}

class MyGameApp extends StatelessWidget {
  const MyGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi-Game Hub',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MenuPage(),
      routes: {
        '/game1': (context) => const SlidingPuzzleApp(),
        '/game2': (context) => const Game2Page(),
        '/game3': (context) => const Game3Page(),
      },
    );
  }
}
