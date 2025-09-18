import 'package:game_getx_flutter/model/game_icon.dart';

class ScoreRecord {
  int? id;
  int runNumber;
  int score;
  GameIcon icon;
  int colorSchemeIndex;
  DateTime timestamp;

  ScoreRecord({
    this.id,
    required this.runNumber,
    required this.score,
    required this.icon,
    required this.colorSchemeIndex,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'runNumber': runNumber,
      'score': score,
      'icon': icon.index,
      'colorSchemeIndex': colorSchemeIndex,
      'timestamp': timestamp.millisecondsSinceEpoch,
    };
  }

  factory ScoreRecord.fromMap(Map<String, dynamic> map) {
    return ScoreRecord(
      id: map['id'],
      runNumber: map['runNumber'],
      score: map['score'],
      icon: GameIcon.values[map['icon']],
      colorSchemeIndex: map['colorSchemeIndex'],
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
    );
  }
}
