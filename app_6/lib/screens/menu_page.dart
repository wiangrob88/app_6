import 'package:flutter/material.dart';
import '../models/game.dart';
import '../widgets/game_card.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final games = [
      Game(
        title: 'Puzzle Game',
        description: 'Solve tricky puzzles!',
        route: '/game1',
        imagePath: 'assets/images/puzzle.png',
        difficulty: 'Medium',
        highScore: 1200,
      ),
      Game(
        title: 'Memory Game',
        description: 'Test your memory skills!',
        route: '/game2',
        imagePath: 'assets/images/memory.png',
        difficulty: 'Easy',
        highScore: 800,
      ),
      Game(
        title: 'Trivia Game',
        description: 'Answer fun questions!',
        route: '/game3',
        imagePath: 'assets/images/trivia.png',
        difficulty: 'Hard',
        highScore: 500,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Game Menu')),
      body: ListView(
        children: games.map((game) => GameCard(game: game)).toList(),
      ),
    );
  }
}
