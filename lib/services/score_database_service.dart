import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:game_getx_flutter/model/score_record.dart';

class ScoreDatabaseService {
  static final ScoreDatabaseService instance = ScoreDatabaseService._();
  static Database? _database;

  ScoreDatabaseService._();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final String path = await getDatabasesPath();
    final String dbPath = join(path, 'game_scores.db');

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE scores(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        runNumber INTEGER,
        score INTEGER,
        icon INTEGER,
        colorSchemeIndex INTEGER,
        timestamp INTEGER
      )
    ''');
  }

  Future<int> insertScore(ScoreRecord record) async {
    final Database db = await database;
    return await db.insert('scores', record.toMap());
  }

  Future<List<ScoreRecord>> getAllScores() async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'scores',
      orderBy: 'runNumber DESC',
    );
    return maps.map((map) => ScoreRecord.fromMap(map)).toList();
  }

  Future<ScoreRecord?> getLastScore() async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'scores',
      orderBy: 'runNumber DESC',
      limit: 1,
    );
    if (maps.isNotEmpty) {
      return ScoreRecord.fromMap(maps.first);
    }
    return null;
  }

  Future<int> getNextRunNumber() async {
    final ScoreRecord? lastScore = await getLastScore();
    return (lastScore?.runNumber ?? 0) + 1;
  }

  Future<List<ScoreRecord>> getTopScores({int limit = 10}) async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'scores',
      orderBy: 'score DESC',
      limit: limit,
    );
    return maps.map((map) => ScoreRecord.fromMap(map)).toList();
  }

  Future<int> deleteScore(int id) async {
    final Database db = await database;
    return await db.delete(
      'scores',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> clearAllScores() async {
    final Database db = await database;
    await db.delete('scores');
  }
}
