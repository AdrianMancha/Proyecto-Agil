// Plain Dart model definitions (no Isar).  Other model files are standalone.

// Shared enums
enum UserRole { admin, usuario }

enum Categoria {
  a,
  b,
  c,
  d,
  e,
  empresarial,
  sabatina,
  dominical,
  femenil,
  infantil,
  juvenil,
}

extension CategoriaX on Categoria {
  String get label {
    switch (this) {
      case Categoria.a:
        return 'A';
      case Categoria.b:
        return 'B';
      case Categoria.c:
        return 'C';
      case Categoria.d:
        return 'D';
      case Categoria.e:
        return 'E';
      case Categoria.empresarial:
        return 'Empresarial';
      case Categoria.sabatina:
        return 'Sabatina';
      case Categoria.dominical:
        return 'Dominical';
      case Categoria.femenil:
        return 'Femenil';
      case Categoria.infantil:
        return 'Infantil';
      case Categoria.juvenil:
        return 'Juvenil';
    }
  }
}

class UserModel {
  int id;
  String email;
  String passwordHash;
  UserRole role;
  // Recuperación local
  String secretQuestion;
  String secretAnswerHash;
  DateTime createdAt;

  UserModel({
    this.id = 0,
    required this.email,
    required this.passwordHash,
    required this.role,
    required this.secretQuestion,
    required this.secretAnswerHash,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'passwordHash': passwordHash,
        'role': role.toString(),
        'secretQuestion': secretQuestion,
        'secretAnswerHash': secretAnswerHash,
        'createdAt': createdAt.toIso8601String(),
      };

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      email: json['email'] as String,
      passwordHash: json['passwordHash'] as String,
      role: UserRole.values.firstWhere(
          (r) => r.toString() == json['role'] as String,
          orElse: () => UserRole.usuario),
      secretQuestion: json['secretQuestion'] as String,
      secretAnswerHash: json['secretAnswerHash'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
