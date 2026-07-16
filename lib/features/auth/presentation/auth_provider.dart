import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/user_model.dart';

class AuthState {
  final AppUser? user;
  final bool isAuthenticated;
  final String? errorMessage;

  AuthState({
    this.user,
    required this.isAuthenticated,
    this.errorMessage,
  });

  AuthState.initial()
      : user = null,
        isAuthenticated = false,
        errorMessage = null;

  AuthState copyWith({
    AppUser? user,
    bool? isAuthenticated,
    String? errorMessage,
  }) {
    return AuthState(
      user: user ?? this.user,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      errorMessage: errorMessage,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState.initial());

  Future<bool> login(String username, String password, UserRole role) async {
    // Fake login logic: accept any valid inputs, simulate 300ms latency
    await Future.delayed(const Duration(milliseconds: 350));
    
    if (username.trim().isEmpty || password.length < 6) {
      state = state.copyWith(errorMessage: 'Invalid username or password (min 6 chars)');
      return false;
    }

    final fakeUser = AppUser(
      id: role == UserRole.admin ? 'admin_01' : 'emp_01',
      username: username,
      email: '$username@company.com',
      role: role,
    );

    state = AuthState(user: fakeUser, isAuthenticated: true);
    return true;
  }

  Future<bool> register(String username, String email, String password, UserRole role) async {
    await Future.delayed(const Duration(milliseconds: 350));

    if (username.trim().isEmpty || !email.contains('@') || password.length < 6) {
      state = state.copyWith(errorMessage: 'Please fill all fields correctly');
      return false;
    }

    final fakeUser = AppUser(
      id: 'emp_${DateTime.now().millisecondsSinceEpoch}',
      username: username,
      email: email,
      role: role,
    );

    state = AuthState(user: fakeUser, isAuthenticated: true);
    return true;
  }

  void logout() {
    state = AuthState.initial();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
