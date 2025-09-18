import 'dart:math';
import 'package:get/get.dart';
import 'package:game_getx_flutter/model/player.dart';
import 'package:game_getx_flutter/model/game_point.dart';
import 'package:game_getx_flutter/model/game_colors.dart';
import 'package:game_getx_flutter/model/game_icon.dart';
import 'package:game_getx_flutter/model/user_preferences.dart';
import 'package:game_getx_flutter/model/score_record.dart';
import 'package:game_getx_flutter/services/preferences_service.dart';
import 'package:game_getx_flutter/services/score_database_service.dart';

class GameController extends GetxController {
  static const int gridWidth = 8;
  static const int gridHeight = 8;

  final Rx<Player> player = Player(x: 3, y: 3).obs;
  final RxList<GamePoint> points = <GamePoint>[].obs;
  final RxInt score = 0.obs;
  final Rx<GameColors> currentColors = GameColors.colorSchemes[0].obs;
  final Rx<GameIcon> selectedIcon = GameIcon.circle.obs;

  final Random _random = Random();
  late final PreferencesService _preferencesService;
  final ScoreDatabaseService _scoreService = ScoreDatabaseService.instance;

  @override
  void onInit() {
    super.onInit();
    _preferencesService = Get.find<PreferencesService>();
    _loadUserPreferences();
    _generateRandomPoint();
  }

  void _loadUserPreferences() {
    final UserPreferences preferences = _preferencesService.getPreferences();
    score.value = preferences.score;
    selectedIcon.value = preferences.selectedIcon;
    
    if (preferences.colorSchemeIndex < GameColors.colorSchemes.length) {
      currentColors.value = GameColors.colorSchemes[preferences.colorSchemeIndex];
    }
  }

  Future<void> _saveScore() async {
    await _preferencesService.updateScore(score.value);
  }

  Future<void> _saveColorScheme() async {
    final int colorIndex = GameColors.colorSchemes.indexOf(currentColors.value);
    if (colorIndex != -1) {
      await _preferencesService.updateColorScheme(colorIndex);
    }
  }

  Future<void> _saveIcon() async {
    await _preferencesService.updateIcon(selectedIcon.value.index);
  }

  void movePlayerUp() {
    player.value.moveUp();
    player.refresh();
    _checkPointCollision();
  }

  void movePlayerDown() {
    player.value.moveDown(gridHeight);
    player.refresh();
    _checkPointCollision();
  }

  void movePlayerLeft() {
    player.value.moveLeft();
    player.refresh();
    _checkPointCollision();
  }

  void movePlayerRight() {
    player.value.moveRight(gridWidth);
    player.refresh();
    _checkPointCollision();
  }

  void _checkPointCollision() {
    final Player currentPlayer = player.value;

    for (int i = points.length - 1; i >= 0; i--) {
      if (points[i].isAtPosition(currentPlayer.x, currentPlayer.y)) {
        final GamePoint collectedPoint = points[i];
        points.removeAt(i);
        score.value++;
        _changeColors(collectedPoint.color);
        _saveScore(); // Guardar score automáticamente
        _generateRandomPoint();
        break;
      }
    }
  }

  void _generateRandomPoint() {
    int newX, newY;
    bool isValidPosition = false;

    do {
      newX = _random.nextInt(gridWidth);
      newY = _random.nextInt(gridHeight);
      isValidPosition = !player.value.isAtPosition(newX, newY);
    } while (!isValidPosition);

    final List<GameColors> availableColors = GameColors.colorSchemes;
    GameColors randomColor;

    do {
      randomColor = availableColors[_random.nextInt(availableColors.length)];
    } while (randomColor == currentColors.value);

    points.add(GamePoint(x: newX, y: newY, color: randomColor));
  }

  void _changeColors(GameColors newColors) {
    currentColors.value = newColors;
    _saveColorScheme(); // Guardar esquema de color automáticamente
  }

  Future<void> resetGame() async {
    // Guardar el score actual en el historial antes de reiniciar
    if (score.value > 0) {
      await _saveScoreToHistory();
    }

    player.value = Player(x: 3, y: 3);
    player.refresh();
    points.clear();
    score.value = 0;
    currentColors.value = GameColors.colorSchemes[0];
    
    // Guardar el reinicio en las preferencias
    await _saveScore();
    await _saveColorScheme();
    
    _generateRandomPoint();
  }

  Future<void> _saveScoreToHistory() async {
    final int runNumber = await _scoreService.getNextRunNumber();
    final int colorIndex = GameColors.colorSchemes.indexOf(currentColors.value);
    
    final ScoreRecord record = ScoreRecord(
      runNumber: runNumber,
      score: score.value,
      icon: selectedIcon.value,
      colorSchemeIndex: colorIndex >= 0 ? colorIndex : 0,
    );
    
    await _scoreService.insertScore(record);
  }

  Future<void> changeIcon(GameIcon newIcon) async {
    selectedIcon.value = newIcon;
    await _saveIcon();
  }

  Future<List<ScoreRecord>> getAllScores() async {
    return await _scoreService.getAllScores();
  }

  Future<List<ScoreRecord>> getTopScores({int limit = 10}) async {
    return await _scoreService.getTopScores(limit: limit);
  }
}
