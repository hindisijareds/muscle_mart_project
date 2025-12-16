import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) => FavoritesRepository());

final favoritesControllerProvider = StateNotifierProvider<FavoritesController, AsyncValue<List<String>>>((ref) {
  final repo = ref.watch(favoritesRepositoryProvider);
  return FavoritesController(repo)..load();
});

final favoriteIdsProvider = Provider<List<String>>((ref) {
  return ref.watch(favoritesControllerProvider).value ?? const <String>[];
});

class FavoritesController extends StateNotifier<AsyncValue<List<String>>> {
  FavoritesController(this._repo) : super(const AsyncValue.loading());

  final FavoritesRepository _repo;

  Future<void> load() async {
    try {
      final ids = await _repo.loadIds();
      state = AsyncValue.data(ids);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> toggle(String id) async {
    final ids = [...(state.value ?? const <String>[])];
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    state = AsyncValue.data(ids);
    await _repo.saveIds(ids);
  }
}
