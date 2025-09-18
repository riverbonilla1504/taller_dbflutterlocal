import 'package:flutter/material.dart';

enum GameIcon {
  circle,
  square,
  triangle,
  star,
  diamond,
}

class GameIconData {
  static const Map<GameIcon, IconData> iconMap = {
    GameIcon.circle: Icons.circle,
    GameIcon.square: Icons.square,
    GameIcon.triangle: Icons.change_history,
    GameIcon.star: Icons.star,
    GameIcon.diamond: Icons.diamond,
  };

  static const Map<GameIcon, String> iconNames = {
    GameIcon.circle: 'Círculo',
    GameIcon.square: 'Cuadrado',
    GameIcon.triangle: 'Triángulo',
    GameIcon.star: 'Estrella',
    GameIcon.diamond: 'Diamante',
  };

  static IconData getIcon(GameIcon icon) {
    return iconMap[icon] ?? Icons.circle;
  }

  static String getName(GameIcon icon) {
    return iconNames[icon] ?? 'Círculo';
  }

  static List<GameIcon> get allIcons => GameIcon.values;
}
