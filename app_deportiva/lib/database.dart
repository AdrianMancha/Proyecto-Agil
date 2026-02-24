import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:path_provider/path_provider.dart';

import 'package:deportivo_app/models/models.dart';
import 'package:deportivo_app/password_hash.dart';

/// Simple JSON-backed database replacement for Isar.
class AppDatabase {
  AppDatabase._();
  static final instance = AppDatabase._();

  final List<UserModel> users = [];
  UserModel? currentUser;

  Future<void> init() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/app_data.json');
      if (await file.exists()) {
        final data = jsonDecode(await file.readAsString());
        if (data['users'] is List) {
          users.clear();
          for (final item in data['users']) {
            users.add(UserModel.fromJson(item));
          }
        }
        if (data['currentUserId'] != null) {
          final id = data['currentUserId'] as int;
          currentUser = _firstWhereOrNull(users, (u) => u.id == id);
        }
      }
    } catch (_) {
      // ignore errors, we'll recreate data
    }

    // ensure a default admin user exists
    if (users.where((u) => u.email == 'admin@admin.com').isEmpty) {
      final admin = UserModel(
        id: _nextUserId(),
        email: 'admin@admin.com',
        passwordHash: PasswordHash.sha256Hex('admin123'),
        role: UserRole.admin,
        secretQuestion: 'color favorito',
        secretAnswerHash: PasswordHash.sha256Hex('verde'),
      );
      users.add(admin);
      await save();
    }
  }

  Future<void> save() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/app_data.json');
      final data = {
        'users': users.map((u) => u.toJson()).toList(),
        'currentUserId': currentUser?.id,
      };
      await file.writeAsString(jsonEncode(data));
    } catch (_) {
      // ignore write errors
    }
  }

  int _nextUserId() {
    if (users.isEmpty) return 1;
    return users.map((u) => u.id).reduce(max) + 1;
  }

  /// Public wrapper for generating a new user id.
  int nextUserId() => _nextUserId();

  /// Utility to find the first element matching [test], or null if none.
  T? _firstWhereOrNull<T>(List<T> list, bool Function(T) test) {
    for (final element in list) {
      if (test(element)) return element;
    }
    return null;
  }
}
