import '../../../core/storage/hive_storage.dart';

class FavoritesRepository {
  Future<List<String>> loadIds() async => HiveStorage.loadFavoriteIds();

  Future<void> saveIds(List<String> ids) async => HiveStorage.saveFavoriteIds(ids);
}
