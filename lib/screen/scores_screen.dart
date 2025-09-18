import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:game_getx_flutter/controller/game_controller.dart';
import 'package:game_getx_flutter/model/score_record.dart';
import 'package:game_getx_flutter/model/game_colors.dart';
import 'package:game_getx_flutter/model/game_icon.dart';

class ScoresScreen extends StatelessWidget {
  const ScoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController gameController = Get.find<GameController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Scores'),
        backgroundColor: gameController.currentColors.value.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<ScoreRecord>>(
        future: gameController.getAllScores(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error al cargar los scores: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final List<ScoreRecord> scores = snapshot.data ?? [];

          if (scores.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.assessment_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No hay scores registrados',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Juega algunas partidas para ver tus resultados aquí',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Header con estadísticas
              Container(
                padding: const EdgeInsets.all(16),
                color: gameController.currentColors.value.backgroundColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard(
                      'Total Partidas',
                      scores.length.toString(),
                      Icons.games,
                      gameController.currentColors.value.primaryColor,
                    ),
                    _buildStatCard(
                      'Mejor Score',
                      scores.isNotEmpty
                          ? scores
                              .map((s) => s.score)
                              .reduce((a, b) => a > b ? a : b)
                              .toString()
                          : '0',
                      Icons.star,
                      Colors.amber,
                    ),
                    _buildStatCard(
                      'Score Promedio',
                      scores.isNotEmpty
                          ? (scores.map((s) => s.score).reduce((a, b) => a + b) /
                                  scores.length)
                              .toStringAsFixed(1)
                          : '0',
                      Icons.trending_up,
                      Colors.green,
                    ),
                  ],
                ),
              ),
              // Lista de scores
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: scores.length,
                  itemBuilder: (context, index) {
                    final ScoreRecord record = scores[index];
                    final GameColors colors = record.colorSchemeIndex < GameColors.colorSchemes.length
                        ? GameColors.colorSchemes[record.colorSchemeIndex]
                        : GameColors.colorSchemes[0];

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      elevation: 2,
                      child: ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: colors.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            GameIconData.getIcon(record.icon),
                            color: colors.primaryColor,
                            size: 24,
                          ),
                        ),
                        title: Row(
                          children: [
                            Text(
                              'Run #${record.runNumber}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: colors.primaryColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${record.score} pts',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(
                                  Icons.palette,
                                  size: 16,
                                  color: colors.primaryColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Esquema de color ${record.colorSchemeIndex + 1}',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  Icons.access_time,
                                  size: 16,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _formatDate(record.timestamp),
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: _buildRankIcon(index, scores.length),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.back(),
        backgroundColor: gameController.currentColors.value.primaryColor,
        child: const Icon(Icons.arrow_back, color: Colors.white),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildRankIcon(int index, int total) {
    if (index == 0 && total > 1) {
      return const Icon(Icons.emoji_events, color: Colors.amber, size: 28);
    } else if (index == 1 && total > 2) {
      return const Icon(Icons.emoji_events, color: Colors.grey, size: 24);
    } else if (index == 2 && total > 3) {
      return const Icon(Icons.emoji_events, color: Colors.brown, size: 20);
    }
    return Text(
      '#${index + 1}',
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.grey,
      ),
    );
  }

  String _formatDate(DateTime date) {
    final DateTime now = DateTime.now();
    final Duration difference = now.difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Ahora mismo';
    }
  }
}
