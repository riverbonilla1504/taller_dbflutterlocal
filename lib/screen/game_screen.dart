import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:game_getx_flutter/controller/game_controller.dart';
import 'package:game_getx_flutter/model/player.dart';
import 'package:game_getx_flutter/model/game_point.dart';
import 'package:game_getx_flutter/model/game_icon.dart';
import 'package:game_getx_flutter/screen/settings_screen.dart';

class GameScreen extends StatelessWidget {
  GameScreen({super.key});

  final GameController gameController = Get.put(GameController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: gameController.currentColors.value.backgroundColor,
        appBar: AppBar(
          backgroundColor: gameController.currentColors.value.primaryColor,
          title: Text(
            'Puntaje: ${gameController.score.value}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: () => Get.to(() => const SettingsScreen()),
            ),
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.white),
              onPressed: () async {
                await gameController.resetGame();
                Get.snackbar(
                  'Juego Reiniciado',
                  'El score se guardó en el historial',
                  backgroundColor: gameController.currentColors.value.primaryColor,
                  colorText: Colors.white,
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  duration: const Duration(seconds: 2),
                );
              },
            ),
          ],
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final double availableHeight = constraints.maxHeight;
            final double availableWidth = constraints.maxWidth;

            final double maxGridSize = availableHeight * 0.6;
            final double gridSize = maxGridSize < availableWidth * 0.8
                ? maxGridSize
                : availableWidth * 0.8;

            final double cellSize = gridSize / GameController.gridWidth;

            return Column(
              children: [
                SizedBox(height: availableHeight * 0.05),
                Expanded(
                  child: Center(child: _buildGameGrid(gridSize, cellSize)),
                ),
                SizedBox(height: availableHeight * 0.02),
                Row(
                  children: [
                    SizedBox(width: availableWidth * 0.05),
                    _buildControlCross(cellSize * 0.8),
                    Expanded(child: Container()),
                  ],
                ),
                SizedBox(height: availableHeight * 0.05),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildGameGrid(double gridSize, double cellSize) {
    return Container(
      width: gridSize,
      height: gridSize,
      decoration: BoxDecoration(
        border: Border.all(
          color: gameController.currentColors.value.primaryColor,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: GameController.gridWidth,
        ),
        itemCount: GameController.gridWidth * GameController.gridHeight,
        itemBuilder: (context, index) {
          final int x = index % GameController.gridWidth;
          final int y = index ~/ GameController.gridWidth;

          return _buildGridCell(x, y, cellSize);
        },
      ),
    );
  }

  Widget _buildGridCell(int x, int y, double cellSize) {
    return Obx(() {
      final Player player = gameController.player.value;
      final List<GamePoint> points = gameController.points;

      bool isPlayerHere = player.isAtPosition(x, y);
      bool isPointHere = points.any((point) => point.isAtPosition(x, y));

      return Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: gameController.currentColors.value.primaryColor.withOpacity(
              0.3,
            ),
            width: 0.5,
          ),
        ),
        child: Center(
          child: isPlayerHere
              ? _buildPlayer(cellSize * 0.6)
              : isPointHere
              ? _buildPoint(cellSize * 0.4, x, y)
              : null,
        ),
      );
    });
  }

  Widget _buildPlayer(double size) {
    return Obx(() => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: gameController.currentColors.value.playerColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 2,
            offset: const Offset(1, 1),
          ),
        ],
      ),
      child: Icon(
        GameIconData.getIcon(gameController.selectedIcon.value),
        color: Colors.white,
        size: size * 0.6,
      ),
    ));
  }

  Widget _buildPoint(double size, int x, int y) {
    final GamePoint? point = gameController.points.firstWhereOrNull(
      (point) => point.isAtPosition(x, y),
    );

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: point?.color.primaryColor ?? Colors.red,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 2,
            offset: const Offset(1, 1),
          ),
        ],
      ),
    );
  }

  Widget _buildControlCross(double size) {
    return SizedBox(
      width: size * 3,
      height: size * 3,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: size,
            child: _buildDirectionalButton(
              icon: Icons.keyboard_arrow_up,
              onPressed: () => gameController.movePlayerUp(),
              size: size,
            ),
          ),
          Positioned(
            top: size,
            left: 0,
            child: _buildDirectionalButton(
              icon: Icons.keyboard_arrow_left,
              onPressed: () => gameController.movePlayerLeft(),
              size: size,
            ),
          ),
          Positioned(
            top: size,
            right: 0,
            child: _buildDirectionalButton(
              icon: Icons.keyboard_arrow_right,
              onPressed: () => gameController.movePlayerRight(),
              size: size,
            ),
          ),
          Positioned(
            bottom: 0,
            left: size,
            child: _buildDirectionalButton(
              icon: Icons.keyboard_arrow_down,
              onPressed: () => gameController.movePlayerDown(),
              size: size,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDirectionalButton({
    required IconData icon,
    required VoidCallback onPressed,
    required double size,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: gameController.currentColors.value.controlColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(size / 2),
          onTap: onPressed,
          child: Icon(icon, color: Colors.white, size: size * 0.5),
        ),
      ),
    );
  }
}
