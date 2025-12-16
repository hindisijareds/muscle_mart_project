import '../../../core/storage/prefs_storage.dart';

class AuthRepository {
  /// Mock register: accepts any email/password with basic validation done in UI.
  Future<void> register({required String email, required String password}) async {
    // In a real app, call API.
    await Future<void>.delayed(const Duration(milliseconds: 350));
    // For mock, do nothing.
  }

  /// Mock login: accepts any email/password (UI validates format/length).
  Future<void> login({required String email, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    await PrefsStorage.setLoggedIn(true);
    await PrefsStorage.setUserEmail(email);
  }

  Future<void> logout() async {
    await PrefsStorage.setLoggedIn(false);
    await PrefsStorage.setUserEmail(null);
  }

  Future<bool> isLoggedIn() => PrefsStorage.getLoggedIn();
  Future<String?> userEmail() => PrefsStorage.getUserEmail();
}
