import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus { unknown, unauthenticated, guest, authenticated }

class AuthState extends Equatable {
  const AuthState({required this.status, this.userId});
  final AuthStatus status;
  final String? userId;

  @override
  List<Object?> get props => [status, userId];

  AuthState copyWith({AuthStatus? status, String? userId}) =>
      AuthState(status: status ?? this.status, userId: userId ?? this.userId);
}

class AuthStateNotifier extends StateNotifier<AuthState> {
  AuthStateNotifier() : super(const AuthState(status: AuthStatus.unknown)) {
    _init();
  }

  Future<void> _init() async {
    // MVP: no persistence; treat as logged out after short splash.
    // await Future<void>.delayed(const Duration(milliseconds: 400));
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  Future<void> login({required String email, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    state = const AuthState(status: AuthStatus.authenticated, userId: 'u_1');
  }

  Future<void> signup({required String name, required String email}) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    state = const AuthState(status: AuthStatus.authenticated, userId: 'u_1');
  }

  void continueAsGuest() {
    state = const AuthState(status: AuthStatus.guest);
  }

  void logout() {
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

final authStateProvider = StateNotifierProvider<AuthStateNotifier, AuthState>((ref) {
  return AuthStateNotifier();
});
