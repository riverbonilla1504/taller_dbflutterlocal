import 'package:game_getx_flutter/model/game_colors.dart';

class GamePoint {
  int x;
  int y;
  GameColors color;

  GamePoint({required this.x, required this.y, required this.color});

  bool isAtPosition(int posX, int posY) {
    return x == posX && y == posY;
  }
}
