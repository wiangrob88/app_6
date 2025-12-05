import 'package:flutter/material.dart';
import '../models/game.dart';

class GameCard extends StatelessWidget {
  final Game game;

  const GameCard({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        leading: Image.asset(game.imagePath, width: 50, height: 50),
        title: Text(game.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        subtitle: Text(
          '${game.description}\nDifficulty: ${game.difficulty}\nHigh Score: ${game.highScore}',
        ),
        trailing: const Icon(Icons.play_arrow),
        onTap: () {
          Navigator.pushNamed(context, game.route);
        },
      ),
    );
  }
}
