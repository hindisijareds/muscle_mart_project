class AuthState {
  final bool isLoggedIn;
  final String? email;

  const AuthState({required this.isLoggedIn, this.email});

  AuthState copyWith({bool? isLoggedIn, String? email}) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      email: email ?? this.email,
    );
  }
}
