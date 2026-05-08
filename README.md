# Ruby Chess Simulation

A command-line Chess Simulation built using Ruby and Object-Oriented Programming principles.

This project demonstrates:
- OOP design
- Board game architecture
- Chess movement logic
- Turn-based gameplay
- CLI rendering
- Move validation
- Clean project structure

---

# Features

- Full 8x8 chess board
- Team A vs Team B gameplay
- Piece movement validation
- Board coordinates (a-h, 1-8)
- Turn management
- Interactive CLI game loop
- Uppercase/Lowercase piece visualization

---

# Teams

| Team | Pieces |
|---|---|
| Team A | WHITE (UPPERCASE) |
| Team B | BLACK (lowercase) |

Example:

```text
8 r n b q k b n r
7 p p p p p p p p
6 . . . . . . . .
5 . . . . . . . .
4 . . . . . . . .
3 . . . . . . . .
2 P P P P P P P P
1 R N B Q K B N R
  a b c d e f g h
```

---

# Project Structure

```bash
chess/
├── bin/
│   └── play
│
├── lib/
│   ├── board.rb
│   ├── game.rb
│   ├── player.rb
│   ├── position.rb
│   │
│   ├── movement/
│   │   ├── sliding.rb
│   │   └── stepping.rb
│   │
│   └── pieces/
│       ├── piece.rb
│       ├── rook.rb
│       ├── bishop.rb
│       ├── knight.rb
│       ├── queen.rb
│       ├── king.rb
│       └── pawn.rb
│
└── README.md
```

---

# Requirements

- Ruby 3.x recommended

Check version:

```bash
ruby -v
```

---

# Setup Instructions

Clone repository:

```bash
git clone git clone https://github.com/rounak-sked/ruby_chess_simulation.git
```

Move into project:

```bash
cd chess
```

---

# How To Run

Run the game:

```bash
ruby bin/play
```

---

# How To Play

Moves are entered using chess notation.

Example:

```text
e2 e4
```

Meaning:
- Move piece from `e2`
- To `e4`

---

# Example Gameplay

```text
=======================================
        RUBY CHESS SIMULATION
=======================================

Team A => WHITE Pieces (UPPERCASE)
Team B => BLACK Pieces (lowercase)

8 r n b q k b n r
7 p p p p p p p p
6 . . . . . . . .
5 . . . . . . . .
4 . . . . . . . .
3 . . . . . . . .
2 P P P P P P P P
1 R N B Q K B N R
  a b c d e f g h

---------------------------------------
Next Move: Team A
---------------------------------------

Enter move (example: e2 e4)
```

---

# Implemented Concepts

- Encapsulation
- Inheritance
- Composition
- Modules
- Reusable movement logic
- Board state management

---

# Author

Built using Ruby for learning system design and OOP concepts.