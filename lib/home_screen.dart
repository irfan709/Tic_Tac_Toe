import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String?> _board = List.filled(9, null);
  String _currentPlayer = 'X';
  String? _winner;
  int _xScore = 0;
  int _oScore = 0;
  Set<int> _winningCells = {};

  void _handleTap(int index) {
    if (_board[index] != null || _winner != null) return;

    setState(() {
      _board[index] = _currentPlayer;
      if (_checkWinner(_currentPlayer)) {
        _winner = _currentPlayer;
        if (_winner == 'X') {
          _xScore++;
        } else if (_winner == 'O') {
          _oScore++;
        }
      } else if (_winner == null && _board.every((e) => e != null)) {
        _winner = "Draw";
      } else {
        _currentPlayer = _currentPlayer == 'X' ? 'O' : 'X';
      }
    });

    if (_winner != null) {
      _showGameOverDialog();
    }
  }

  bool _checkWinner(String player) {
    const winningCombinations = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var combo in winningCombinations) {
      if (_board[combo[0]] == player &&
          _board[combo[1]] == player &&
          _board[combo[2]] == player) {
        _winningCells = combo.toSet();
        return true;
      }
    }
    return false;
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (_) => AlertDialog(
            title: const Text("Game Over"),
            content: Text(
              _winner == "Draw" ? "It's a Draw!" : "$_winner Wins!",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  _resetGame();
                  Navigator.of(context).pop();
                },
                child: const Text("Restart Game"),
              ),
            ],
          ),
    );
  }

  void _resetGame() {
    setState(() {
      _board = List.filled(9, null);
      _currentPlayer = 'X';
      _winner = null;
      _winningCells.clear();
    });
  }

  void _clearScore() {
    setState(() {
      _xScore = 0;
      _oScore = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tic Tac Toe"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _winner != null
                  ? (_winner == "Draw" ? "It's a Draw!" : "$_winner Wins!")
                  : "$_currentPlayer's Turn",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _currentPlayer == 'X' ? Colors.red : Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Score: X: $_xScore - O: $_oScore",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 300,
              height: 300,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  final isWinningCell = _winningCells.contains(index);
                  final cellValue = _board[index];

                  return InkWell(
                    onTap: () => _handleTap(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isWinningCell ? Colors.green[300] : Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.black),
                      ),
                      child: Center(
                        child: Text(
                          cellValue ?? '',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: cellValue == 'X' ? Colors.red : Colors.blue,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: _resetGame,
              child: const Text("Restart Game"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: _clearScore,
              child: const Text("Clear Score"),
            ),
          ],
        ),
      ),
    );
  }
}
