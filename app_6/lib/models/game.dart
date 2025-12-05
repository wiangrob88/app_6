class Game {
  final String title;
  final String description;
  final String route;
  final String imagePath;
  final String difficulty;
  int highScore;

  Game({
    required this.title,
    required this.description,
    required this.route,
    required this.imagePath,
    required this.difficulty,
    this.highScore = 0,
  });
}
