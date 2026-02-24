import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:deportivo_app/models/models.dart';
import 'package:deportivo_app/auth_service.dart';

class SessionState {
  final UserModel? user;
  final bool loading;

  const SessionState({required this.user, required this.loading});

  bool get isLoggedIn => user != null;
  bool get isAdmin => user?.role == UserRole.admin;
}

class SessionController extends StateNotifier<SessionState> {
  SessionController(this._auth)
      : super(const SessionState(user: null, loading: true)) {
    _init();
  }

  final AuthService _auth;

  Future<void> _init() async {
    final user = await _auth.getPersistedSession();
    state = SessionState(user: user, loading: false);
  }

  Future<String?> login({required String email, required String password}) async {
    state = SessionState(user: state.user, loading: true);
    try {
      final user = await _auth.login(email: email, password: password);
      state = SessionState(user: user, loading: false);
      return null;
    } catch (e) {
      state = const SessionState(user: null, loading: false);
      return e.toString();
    }
  }

  Future<void> logout() async {
    await _auth.logout();
    state = const SessionState(user: null, loading: false);
  }
}

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final sessionProvider =
    StateNotifierProvider<SessionController, SessionState>((ref) {
  return SessionController(ref.watch(authServiceProvider));
});
