import 'package:sqflite/sqflite.dart';
import 'package:petshop/features/favorites/infrastructure/local/app_database.dart';
import 'package:petshop/features/favorites/infrastructure/local/favorite_entity.dart';

class FavoriteDao {
  final AppDatabase _appDatabase;

  const FavoriteDao({required AppDatabase appDatabase})
      : _appDatabase = appDatabase;

  Future<void> insertFavorite(FavoriteEntity favorite) async {
    final db = await _appDatabase.database;
    await db.insert(
      'favorites',
      favorite.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavorite(String id) async {
    final db = await _appDatabase.database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<FavoriteEntity>> getAllFavorites() async {
    final db = await _appDatabase.database;
    final List<Map<String, dynamic>> maps = await db.query('favorites');
    return maps.map((map) => FavoriteEntity.fromMap(map)).toList();
  }
}
