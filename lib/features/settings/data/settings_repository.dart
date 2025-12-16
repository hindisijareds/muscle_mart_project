import '../../../core/storage/prefs_storage.dart';

class SettingsRepository {
  Future<bool> getDarkMode() => PrefsStorage.getDarkMode();
  Future<void> setDarkMode(bool value) => PrefsStorage.setDarkMode(value);
}
