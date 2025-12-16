import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/auth_repository.dart';
import '../domain/auth_state.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository());

final authControllerProvider = Provider<AuthController>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthController(repo)..load();
});

class AuthController {
  AuthController(this._repo);

  final AuthRepository _repo;

  final _state = StateController<AuthState>(const AuthState(isLoggedIn: false));
  StateController<AuthState> get _s => _state;

  AuthState get state => _s.state;

  final _streamController = StreamController<AuthState>.broadcast();
  Stream<AuthState> get authStateStream => _streamController.stream;

  Future<void> load() async {
    final logged = await _repo.isLoggedIn();
    final email = await _repo.userEmail();
    _s.state = AuthState(isLoggedIn: logged, email: email);
    _streamController.add(_s.state);
  }

  Future<void> login(String email, String password) async {
    await _repo.login(email: email, password: password);
    await load();
  }

  Future<void> register(String email, String password) async {
    await _repo.register(email: email, password: password);
    // Auto-login after register for smooth UX:
    await _repo.login(email: email, password: password);
    await load();
  }

  Future<void> logout() async {
    await _repo.logout();
    await load();
  }
}
