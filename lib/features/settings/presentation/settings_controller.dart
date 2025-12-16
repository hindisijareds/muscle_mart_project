import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) => SettingsRepository());

final darkModeProvider = StateProvider<bool>((ref) => false);

final settingsControllerProvider = Provider<SettingsController>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  final controller = SettingsController(ref, repo);
  controller.load();
  return controller;
});

class SettingsController {
  SettingsController(this._ref, this._repo);

  final Ref _ref;
  final SettingsRepository _repo;

  Future<void> load() async {
    final v = await _repo.getDarkMode();
    _ref.read(darkModeProvider.notifier).state = v;
  }

  Future<void> toggleDarkMode(bool value) async {
    _ref.read(darkModeProvider.notifier).state = value;
    await _repo.setDarkMode(value);
  }
}
