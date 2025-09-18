import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:game_getx_flutter/controller/game_controller.dart';
import 'package:game_getx_flutter/model/game_icon.dart';
import 'package:game_getx_flutter/model/game_colors.dart';
import 'package:game_getx_flutter/screen/scores_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController gameController = Get.find<GameController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
        backgroundColor: gameController.currentColors.value.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sección de iconos
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.style,
                          color: gameController.currentColors.value.primaryColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Seleccionar Icono del Jugador',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: gameController.currentColors.value.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Obx(() => Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: GameIconData.allIcons.map((icon) {
                        final bool isSelected = gameController.selectedIcon.value == icon;
                        return GestureDetector(
                          onTap: () => gameController.changeIcon(icon),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? gameController.currentColors.value.primaryColor
                                  : gameController.currentColors.value.backgroundColor,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? gameController.currentColors.value.primaryColor
                                    : Colors.grey.shade300,
                                width: isSelected ? 3 : 1,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: gameController.currentColors.value.primaryColor
                                            .withOpacity(0.3),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      )
                                    ]
                                  : null,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  GameIconData.getIcon(icon),
                                  size: 32,
                                  color: isSelected
                                      ? Colors.white
                                      : gameController.currentColors.value.primaryColor,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  GameIconData.getName(icon),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? Colors.white
                                        : gameController.currentColors.value.primaryColor,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    )),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Sección de información del juego
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: gameController.currentColors.value.primaryColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Información del Juego',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: gameController.currentColors.value.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Obx(() => Column(
                      children: [
                        _buildInfoRow(
                          'Score Actual',
                          '${gameController.score.value} puntos',
                          Icons.score,
                          gameController.currentColors.value.primaryColor,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          'Icono Seleccionado',
                          GameIconData.getName(gameController.selectedIcon.value),
                          GameIconData.getIcon(gameController.selectedIcon.value),
                          gameController.currentColors.value.primaryColor,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          'Esquema de Color',
                          'Esquema ${gameController.currentColors.value == GameColors.colorSchemes[0] ? '1' : gameController.currentColors.value == GameColors.colorSchemes[1] ? '2' : gameController.currentColors.value == GameColors.colorSchemes[2] ? '3' : gameController.currentColors.value == GameColors.colorSchemes[3] ? '4' : '5'}',
                          Icons.palette,
                          gameController.currentColors.value.primaryColor,
                        ),
                      ],
                    )),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Botones de acción
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => Get.to(() => const ScoresScreen()),
                    icon: const Icon(Icons.assessment, color: Colors.white),
                    label: const Text(
                      'Ver Historial de Scores',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: gameController.currentColors.value.primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await gameController.resetGame();
                      Get.back();
                      Get.snackbar(
                        'Juego Reiniciado',
                        'El juego se ha reiniciado y el score se guardó en el historial',
                        backgroundColor: gameController.currentColors.value.primaryColor,
                        colorText: Colors.white,
                        icon: const Icon(Icons.refresh, color: Colors.white),
                      );
                    },
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text(
                      'Reiniciar Juego',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.back(),
        backgroundColor: gameController.currentColors.value.primaryColor,
        child: const Icon(Icons.arrow_back, color: Colors.white),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
