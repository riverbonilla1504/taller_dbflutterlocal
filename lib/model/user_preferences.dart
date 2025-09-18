import 'package:game_getx_flutter/model/game_icon.dart';

class UserPreferences {
  int score;
  int colorSchemeIndex;
  GameIcon selectedIcon;

  UserPreferences({
    this.score = 0,
    this.colorSchemeIndex = 0,
    this.selectedIcon = GameIcon.circle,
  });

  Map<String, dynamic> toMap() {
    return {
      'score': score,
      'colorSchemeIndex': colorSchemeIndex,
      'selectedIcon': selectedIcon.index,
    };
  }

  factory UserPreferences.fromMap(Map<String, dynamic> map) {
    return UserPreferences(
      score: map['score'] ?? 0,
      colorSchemeIndex: map['colorSchemeIndex'] ?? 0,
      selectedIcon: GameIcon.values[map['selectedIcon'] ?? 0],
    );
  }
}
