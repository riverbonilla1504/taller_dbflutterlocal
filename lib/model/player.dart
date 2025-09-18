class Player {
  int x;
  int y;

  Player({
    required this.x,
    required this.y,
  });

  void moveUp() {
    if (y > 0) y--;
  }

  void moveDown(int gridHeight) {
    if (y < gridHeight - 1) y++;
  }

  void moveLeft() {
    if (x > 0) x--;
  }

  void moveRight(int gridWidth) {
    if (x < gridWidth - 1) x++;
  }

  bool isAtPosition(int posX, int posY) {
    return x == posX && y == posY;
  }
}
