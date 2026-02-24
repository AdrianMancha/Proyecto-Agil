import 'package:deportivo_app/database.dart';
import 'package:deportivo_app/models/models.dart';
import 'package:deportivo_app/password_hash.dart';

// simplified authentication service that uses AppDatabase

class AuthService {
  AppDatabase get _db => AppDatabase.instance;

  Future<UserModel?> getPersistedSession() async {
    // session stored in memory
    return _db.currentUser;
  }

  UserModel? _findUserByEmail(String email) {
    for (final u in _db.users) {
      if (u.email.toLowerCase() == email.toLowerCase()) return u;
    }
    return null;
  }

  Future<UserModel> login(
      {required String email, required String password}) async {
    final user = _findUserByEmail(email);
    if (user == null) {
      throw Exception('Usuario no encontrado');
    }

    final hash = PasswordHash.sha256Hex(password);
    if (hash != user.passwordHash) {
      throw Exception('Contraseña incorrecta');
    }

    _db.currentUser = user;
    await _db.save();

    return user;
  }

  Future<void> logout() async {
    _db.currentUser = null;
    await _db.save();
  }

  Future<String?> resetPasswordByQuestion({
    required String email,
    required String answer,
    required String newPassword,
  }) async {
    final user = _findUserByEmail(email);
    if (user == null) return 'Usuario no encontrado';

    final answerHash = PasswordHash.sha256Hex(answer.trim().toLowerCase());
    if (answerHash != user.secretAnswerHash) return 'Respuesta incorrecta';

    user.passwordHash = PasswordHash.sha256Hex(newPassword);
    await _db.save();

    return null;
  }

  Future<String?> registerUser({
    required UserModel admin,
    required String email,
    required String password,
    required String secretQuestion,
    required String secretAnswer,
    required UserRole role,
  }) async {
    if (admin.role != UserRole.admin) return 'Sin permisos';

    final exists = _findUserByEmail(email);
    if (exists != null) return 'Ese correo ya existe';

    final u = UserModel(
      id: 0, // will be assigned below
      email: email.trim(),
      passwordHash: PasswordHash.sha256Hex(password),
      role: role,
      secretQuestion: secretQuestion.trim(),
      secretAnswerHash:
          PasswordHash.sha256Hex(secretAnswer.trim().toLowerCase()),
    );

    u.id = _db.nextUserId();
    _db.users.add(u);
    await _db.save();

    return null;
  }
}
