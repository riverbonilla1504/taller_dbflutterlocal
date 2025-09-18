import 'package:flutter/material.dart';

class GameColors {
  Color primaryColor;
  Color backgroundColor;
  Color playerColor;
  Color pointColor;
  Color controlColor;

  GameColors({
    required this.primaryColor,
    required this.backgroundColor,
    required this.playerColor,
    required this.pointColor,
    required this.controlColor,
  });

  static List<GameColors> get colorSchemes => [
    GameColors(
      primaryColor: Colors.blue,
      backgroundColor: Colors.blue.shade50,
      playerColor: Colors.blue.shade700,
      pointColor: Colors.red,
      controlColor: Colors.blue.shade600,
    ),
    GameColors(
      primaryColor: Colors.green,
      backgroundColor: Colors.green.shade50,
      playerColor: Colors.green.shade700,
      pointColor: Colors.orange,
      controlColor: Colors.green.shade600,
    ),
    GameColors(
      primaryColor: Colors.purple,
      backgroundColor: Colors.purple.shade50,
      playerColor: Colors.purple.shade700,
      pointColor: Colors.yellow,
      controlColor: Colors.purple.shade600,
    ),
    GameColors(
      primaryColor: Colors.red,
      backgroundColor: Colors.red.shade50,
      playerColor: Colors.red.shade700,
      pointColor: Colors.green,
      controlColor: Colors.red.shade600,
    ),
    GameColors(
      primaryColor: Colors.orange,
      backgroundColor: Colors.orange.shade50,
      playerColor: Colors.orange.shade700,
      pointColor: Colors.blue,
      controlColor: Colors.orange.shade600,
    ),
  ];
}
