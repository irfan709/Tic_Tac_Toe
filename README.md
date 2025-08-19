# Tic Tac Toe Flutter App

A simple Tic Tac Toe game built with Flutter. Play the classic game of Tic Tac Toe with two players on the same device. The app keeps track of scores, highlights the winning combination, and allows restarting and clearing scores.

---

## Features

- **Two-player gameplay**: Players take turns tapping the grid to place their marks (X and O).
- **Win detection**: Automatically detects a win or a draw.
- **Winning cells highlighted**: The three cells that create the winning line are visually highlighted.
- **Score tracking**: Keeps track of scores for both players (X and O).
- **Game restart**: Restart the game anytime while keeping the scores.
- **Clear scores**: Reset scores to zero.
- **Simple UI**: Clean and minimal user interface with clear feedback on the current player and game status.

---

## How to Play

1. Players take turns tapping on an empty cell to place their mark (X or O).
2. The game automatically checks for a winner after every move.
3. When a player wins, the winning line is highlighted, and a dialog shows the result.
4. If all cells are filled without a winner, the game ends in a draw.
5. Use the "Restart Game" button to start a new game.
6. Use the "Clear Score" button to reset the scores.


## Getting Started

### Prerequisites

- Flutter SDK installed (https://flutter.dev/docs/get-started/install)
- An IDE such as VS Code or Android Studio

### Running the App

1. **Clone this repository:**
  - git clone <repository_url>

2. **Navigate into the project directory:**
   - cd tic-tac-toe-flutter

3. **Get the dependencies:**
   - flutter pub get

## Code Overview

- **State management:** Uses `StatefulWidget` to manage game state.
- **Board:** Represented by a list of 9 cells.
- **Current player:** Alternates between `'X'` and `'O'`.
- **Winner detection:** Checks all possible winning combinations.
- **UI:** Uses `GridView` for the 3x3 grid and highlights winning cells.
- **Dialogs:** Shows a popup when the game ends (win or draw).
