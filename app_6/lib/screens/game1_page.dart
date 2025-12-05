
// lib/main.dart
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const SlidingPuzzleApp());
}

class SlidingPuzzleApp extends StatelessWidget {
  const SlidingPuzzleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sliding Puzzle',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PuzzlePage(),
    );
  }
}

class PuzzlePage extends StatefulWidget {
  const PuzzlePage({super.key});

  @override
  State<PuzzlePage> createState() => _PuzzlePageState();
}

class _PuzzlePageState extends State<PuzzlePage> {
  static const int size = 4; // 4x4 grid
  late List<int> tiles; // 0 represents the empty space
  int moves = 0;

  @override
  void initState() {
    super.initState();
    tiles = _goalState();
    _shuffleSolvable();
  }

  List<int> _goalState() => List<int>.generate(size * size, (i) => i) /* 0..15 */;

  void _shuffleSolvable() {
    final rng = Random();
    tiles = List<int>.from(_goalState());
    // Fisher-Yates shuffle
    for (int i = tiles.length - 1; i > 0; i--) {
      int j = rng.nextInt(i + 1);
      final tmp = tiles[i];
      tiles[i] = tiles[j];
      tiles[j] = tmp;
    }
    // Ensure solvable; if not, swap last two non-empty tiles
    if (!_isSolvable(tiles)) {
      int a = tiles.indexWhere((v) => v != 0);
      int b = tiles.lastIndexWhere((v) => v != 0);
      final tmp = tiles[a];
      tiles[a] = tiles[b];
      tiles[b] = tmp;
    }
    // Avoid starting in solved state
    if (_isSolved()) {
      tiles = [for (final t in tiles) t]; // do nothing or reshuffle again
      _shuffleSolvable();
      return;
    }
    moves = 0;
    setState(() {});
  }

  bool _isSolved() {
    for (int i = 0; i < tiles.length; i++) {
      if (tiles[i] != i) return false;
    }
    return true;
  }

  // Solvability check for 4x4 puzzle:
  // For even grid width:
  // puzzle is solvable if (blankRowFromBottom is even) == (inversionCount is odd)
  // Reference rule adapted for standard 15-puzzle.
  bool _isSolvable(List<int> arr) {
    int inv = 0;
    for (int i = 0; i < arr.length; i++) {
      for (int j = i + 1; j < arr.length; j++) {
        if (arr[i] != 0 && arr[j] != 0 && arr[i] > arr[j]) inv++;
      }
    }
    int blankIndex = arr.indexOf(0);
    int blankRowFromTop = blankIndex ~/ size;
    int blankRowFromBottom = size - blankRowFromTop; // 1-based
    // For 4x4: solvable if (blankRowFromBottom is even) XOR (inversions is even)
    // Equivalent to: (blank even && inv odd) || (blank odd && inv even)
    bool blankEven = blankRowFromBottom % 2 == 0;
    bool invEven = inv % 2 == 0;
    return (blankEven && !invEven) || (!blankEven && invEven);
  }

  void _onTileTap(int index) {
    final emptyIndex = tiles.indexOf(0);
    if (_isAdjacent(index, emptyIndex)) {
      setState(() {
        tiles[emptyIndex] = tiles[index];
        tiles[index] = 0;
        moves++;
      });
      if (_isSolved()) {
        _showWinDialog();
      }
    }
  }

  bool _isAdjacent(int a, int b) {
    final ax = a % size;
    final ay = a ~/ size;
    final bx = b % size;
    final by = b ~/ size;
    return (ax == bx && (ay - by).abs() == 1) || (ay == by && (ax - bx).abs() == 1);
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('You solved it!'),
        content: Text('Moves: $moves'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _shuffleSolvable();
            },
            child: const Text('Play again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double boardPadding = 16;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sliding Puzzle (4×4)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: _shuffleSolvable,
            tooltip: 'Shuffle',
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double sizePx = min(constraints.maxWidth, constraints.maxHeight) - boardPadding * 2;
          final double tileSize = sizePx / size;

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Moves: $moves', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                Container(
                  width: sizePx,
                  height: sizePx,
                  padding: EdgeInsets.all(boardPadding),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: size,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                    ),
                    itemCount: tiles.length,
                    itemBuilder: (context, index) {
                      final value = tiles[index];
                      if (value == 0) {
                        return _EmptyTile(tileSize: tileSize);
                      }
                      return _NumberTile(
                        value: value,
                        tileSize: tileSize,
                        onTap: () => _onTileTap(index),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _shuffleSolvable,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Shuffle'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NumberTile extends StatelessWidget {
  final int value;
  final double tileSize;
  final VoidCallback onTap;

  const _NumberTile({
    required this.value,
    required this.tileSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Center(
          child: Text(
            '$value',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
          ),
        ),
      ),
    );
  }
}

class _EmptyTile extends StatelessWidget {
  final double tileSize;

  const _EmptyTile({required this.tileSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
    );
  }
}
